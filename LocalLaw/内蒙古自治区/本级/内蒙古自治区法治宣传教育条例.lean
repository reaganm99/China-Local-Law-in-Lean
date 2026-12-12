import Std

/- 《内蒙古自治区法治宣传教育条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7d91cbb09cb
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区法治宣传教育条例»

/- 原文
第五条　法治宣传教育的对象是一切有接受教育能力的公民，重点是公职人员和青少年。
法治宣传教育应当根据不同时期经济社会发展状况和现实需要，确定主要内容和基本要求，增强针对性和实效性。
在少数民族聚居的地方开展法治宣传教育，应当使用国家通用语言文字，根据需要可以同时使用国家通用语言文字和当地通用的少数民族语言文字。
-/

/- 少数民族聚居地宣传语言。在少数民族聚居地开展法治宣传教育必须使用国家通用语言文字，根据需要可同时使用当地通用的少数民族语言文字。 -/
def Article5Language (minorityLocality common localLanguage needed : Bool) : Bool :=
  !minorityLocality || (common && (!localLanguage || needed))

theorem article5_commonLanguageRequired (needed : Bool) :
    Article5Language true false true needed = false := by
  rfl

example : Article5Language true true true true = true := by decide
example : Article5Language true false true true = false := by decide

/- 原文
第二十六条　国家机关、企业事业单位、社会团体和其他组织未按照本条例规定履行法治宣传教育工作职责的，由旗县级以上人民政府司法行政部门提出限期整改建议；逾期不改正的，由具有管理权限的机关给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 逾期未整改的通报批评。相关单位未按规定履行法治宣传教育职责，经提出限期整改建议后逾期不改正的，由具备管理权限的机关给予通报批评。 -/
def Article26Criticism
    (breach advice issuedByCompetentAuthority overdue uncorrected : Bool) : Bool :=
  breach && advice && issuedByCompetentAuthority && overdue && uncorrected

theorem article26_deadlineRequired (breach advice competent uncorrected : Bool) :
    Article26Criticism breach advice competent false uncorrected = false := by
  simp [Article26Criticism]

example : Article26Criticism true true true true true = true := by decide
example : Article26Criticism true true false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区法治宣传教育条例»
