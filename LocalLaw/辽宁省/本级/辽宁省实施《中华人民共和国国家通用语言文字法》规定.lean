import Std

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2005-05-28
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国国家通用语言文字法》规定»

/- 原文
第十三条　违反本规定的，由县级以上人民政府语言文字工作主管部门或者其他有关部门对直接责任人员进行批评教育，责令改正；拒不改正的，予以警告，并督促其限期改正；或者依据有关法律、法规进行处理。
-/

/- 拒不改正时的警告。依本规定处理，且违反规定并拒不改正时，予以警告并督促限期改正。 -/
def requiresWarning (violation refusedCorrection handledUnderThisRule : Bool) : Bool :=
  violation && refusedCorrection && handledUnderThisRule

theorem warnUncorrectedViolation :
    requiresWarning true true true = true := rfl

example : requiresWarning true false true = false := rfl
example : requiresWarning true true false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国国家通用语言文字法》规定»
