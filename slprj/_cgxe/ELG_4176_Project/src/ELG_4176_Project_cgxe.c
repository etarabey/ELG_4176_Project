/* Include files */

#include "ELG_4176_Project_cgxe.h"
#include "m_vLPFItRXOq1cC6xjN5SrIC.h"

unsigned int cgxe_ELG_4176_Project_method_dispatcher(SimStruct* S, int_T method,
  void* data)
{
  if (ssGetChecksum0(S) == 4233287520 &&
      ssGetChecksum1(S) == 4178561180 &&
      ssGetChecksum2(S) == 2262516864 &&
      ssGetChecksum3(S) == 1914208347) {
    method_dispatcher_vLPFItRXOq1cC6xjN5SrIC(S, method, data);
    return 1;
  }

  return 0;
}
