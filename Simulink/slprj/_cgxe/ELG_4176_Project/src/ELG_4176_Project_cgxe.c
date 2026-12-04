/* Include files */

#include "ELG_4176_Project_cgxe.h"
#include "m_Rxcf2s4RuB4sdW8izvOotD.h"

unsigned int cgxe_ELG_4176_Project_method_dispatcher(SimStruct* S, int_T method,
  void* data)
{
  if (ssGetChecksum0(S) == 4093135474 &&
      ssGetChecksum1(S) == 3940223349 &&
      ssGetChecksum2(S) == 828313743 &&
      ssGetChecksum3(S) == 3883457880) {
    method_dispatcher_Rxcf2s4RuB4sdW8izvOotD(S, method, data);
    return 1;
  }

  return 0;
}
