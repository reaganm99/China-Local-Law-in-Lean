import Std

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2006-05-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第十条　下列人员的普通话水平应当达到如下等级标准：
（一）公务员为三级甲等以上，在乡镇机关工作的公务员可以为三级乙等。
（二）自治区级广播电台、电视台的播音员、节目主持人为一级甲等；设区的市广播电台、电视台的播音员、节目主持人为一级乙等以上；县级广播电台、电视台的播音员、节目主持人为二级甲等以上。
（三）影视话剧演员为一级乙等以上。
（四）教师为二级乙等以上，其中从事语文教学的教师和对外汉语教学的教师不得低于二级甲等；县级人民政府驻地以外的乡镇、村学校的教师可以为三级甲等以上，其中从事语文教学的教师不得低于二级乙等。
（五）普通高等院校、中等职业学校的学生为三级甲等以上，其中汉语言文学专业、师范类专业以及其他与口语表达密切相关专业的学生不得低于二级乙等。
（六）公共服务行业的播音员、解说员、导游员、话务员等特定岗位人员为二级乙等以上。
前款所列人员的普通话水平尚未达到前款规定标准的，分别由人事行政部门、广播电视行政部门、文化行政部门、教育行政部门和公共服务行业主管部门根据情况进行培训。
1956年1月1日以前出生的在职公务员和1954年1月1日以前出生的在职教师的普通话水平，不适用本条第一款第一项和第四项的规定。
-/

/- 公务员的普通话等级。等级用从高到低的序号表示，三级甲等为5，三级乙等为6。乡镇机关公务员可为三级乙等。在职且1956年1月1日前出生的公务员不适用该等级要求。 -/
def civilServantMandarinCompliant (inService bornBeforeCutoff township : Bool) (rank : Fin 6) : Bool :=
  (inService && bornBeforeCutoff) ||
    decide (rank.val < (if township then 6 else 5))

theorem gradeThreeBAllowedInTownship :
    civilServantMandarinCompliant true false true 5 = true ∧
    civilServantMandarinCompliant true false false 5 = false := by decide

example : civilServantMandarinCompliant true true false 5 = true := by decide
example : civilServantMandarinCompliant false true false 5 = false := by decide
example : civilServantMandarinCompliant true false false 4 = true := by decide

/- 原文
第十五条　国家机关公文、教科书不得使用不符合现代汉语词汇和语法规范的网络词语。新闻报道除需要外，不得使用不符合现代汉语词汇和语法规范的网络词语。
-/

/- 三类文本中的非规范网络词语。国家机关公文和教科书不得使用不符合现代汉语词汇和语法规范的网络词语。新闻报道有需要时适用例外。 -/
inductive CoveredText where
  | officialDocument | textbook | newsReport

def webTermsPermitted (kind : CoveredText) (usesNonstandardTerms needed : Bool) : Bool :=
  !usesNonstandardTerms ||
    match kind with
    | .officialDocument | .textbook => false
    | .newsReport => needed

theorem necessityExceptionLimitedToNews :
    webTermsPermitted .newsReport true true = true ∧
    webTermsPermitted .officialDocument true true = false ∧
    webTermsPermitted .textbook true true = false := by decide

example : webTermsPermitted .newsReport true false = false := by decide
example : webTermsPermitted .textbook false false = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法»
