/* Include files */

#include "ELG_4176_Project_cgxe.h"
#include "m_ADz2looGnnMifWcH62DAuB.h"

unsigned int cgxe_ELG_4176_Project_method_dispatcher(SimStruct* S, int_T method,
  void* data)
{
  if (ssGetChecksum0(S) == 2203926465 &&
      ssGetChecksum1(S) == 708195664 &&
      ssGetChecksum2(S) == 775739073 &&
      ssGetChecksum3(S) == 1479966222) {
    method_dispatcher_ADz2looGnnMifWcH62DAuB(S, method, data);
    return 1;
  }

  return 0;
}
