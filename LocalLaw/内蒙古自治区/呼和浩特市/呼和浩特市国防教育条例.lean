import Std

/- 《呼和浩特市国防教育条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282e5c4671be
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e5c4671be
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市国防教育条例»

/- 原文
第一条　为了普及和加强国防教育，增强全民的国防观念，促进国防建设和社会主义精神文明建设，弘扬爱国主义精神，根据《中华人民共和国国防法》、《中华人民共和国国防教育法》及有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的精神文明建设与爱国主义。记录两项目的的合取 -/
def art1CivilPurposes (civilization patriotism : Bool) : Bool :=
  civilization && patriotism

theorem art1BothPurposes (civilization : Bool) :
    art1CivilPurposes civilization false = false := by
  cases civilization <;> decide

example : art1CivilPurposes true true = true := by decide
example : art1CivilPurposes false true = false := by decide

/- 原文
第二条　国防教育贯彻全民参与、长期坚持、讲求实效的方针，实行经常教育和集中教育相结合、普及教育和重点教育相结合、理论教育和行为教育相结合的原则，针对不同对象，确定相应的教育内容，分类组织实施。
-/

/- 一般教学组织原则。经常教育与集中教育应结合，选择其中一类不能满足这一原则 -/
def art2EducationalPair (regularEducation concentratedEducation : Bool) : Bool :=
  regularEducation && concentratedEducation

theorem art2RegularAndConcentrated (concentratedEducation : Bool) :
    art2EducationalPair true concentratedEducation = concentratedEducation := by
  cases concentratedEducation <;> decide

example : art2EducationalPair true true = true := by decide
example : art2EducationalPair false true = false := by decide

/- 原文
第六条　有关行政部门和单位结合各自职能履行下列职责:
（一）教育行政部门应当将国防教育列入教育工作计划，加强对学校国防教育的组织、指导、监督和考核；
（二）民政、人力资源和社会保障、司法行政部门应当结合拥军优属、安置转业复员退伍军人、法制宣传开展国防教育活动；
（三）文化、新闻出版、广播电影电视部门应当根据形势和任务的需要，做好国防教育宣传工作；
（四）广播电台、电视台、报社、政府信息网络等媒体应当开设国防教育栏目和专题节目，宣传和普及国防教育知识；
（五）工会、共产主义青年团、妇女联合会以及其他有关社会团体，协助各级人民政府开展多种形式的国防教育活动；
（六）征兵、国防科研生产、国民经济动员、人民防空、国防交通、军事设施保护、邮政、通讯等工作的主管部门，应当依照有关法律法规的规定开展国防教育工作。
-/

/- 第四项的一般媒体宣传形式。有关媒体应开设栏目和专题节目 -/
def art6MediaFormats (column specialProgram : Bool) : Bool := column && specialProgram

theorem art6NeedsSpecialProgram (column : Bool) :
    art6MediaFormats column false = false := by
  cases column <;> decide

example : art6MediaFormats true true = true := by decide
example : art6MediaFormats false true = false := by decide

/- 原文
第十八条　市和旗县区人民政府鼓励社会组织或者个人以捐资、捐物等形式资助国防教育事业，支持国防教育工作。
-/

/- 社会资助的明列实例。社会组织或个人以捐资、捐物形式资助受到鼓励；仅识别明列实例 -/
def art18ListedDonation (funds goods : Bool) : Bool := funds || goods

theorem art18GoodsQualify (funds : Bool) :
    art18ListedDonation funds true = true := by
  cases funds <;> decide

example : art18ListedDonation true false = true := by decide
example : art18ListedDonation false false = false := by decide

/- 原文
第二十一条　市和旗县区人民政府国防教育工作机构根据本地区本部门的特点和实际情况，依据国防教育大纲，编写宣传材料，利用音像、电子读物、网络等现代化教育教学手段，宣传和普及国防知识。
-/

/- 宣传材料编写与现代媒介宣传。编写宣传材料和利用现代媒介宣传是所选部分的两项工作 -/
def art21PublicityWork (materials modernMedia : Bool) : Bool :=
  materials && modernMedia

theorem art21MediaRequiresMaterials (materials : Bool) :
    art21PublicityWork materials true = materials := by
  cases materials <;> decide

example : art21PublicityWork true true = true := by decide
example : art21PublicityWork true false = false := by decide

/- 原文
第二十四条　市和旗县区人民政府对在国防教育工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
-/

/- 行政表彰与奖励。对成绩显著的单位和个人应同时给予表彰和奖励 -/
def art24RecognitionSatisfied (distinction commendation reward : Bool) : Bool :=
  !distinction || (commendation && reward)

theorem art24RewardRequired (commendation : Bool) :
    art24RecognitionSatisfied true commendation false = false := by
  cases commendation <;> decide

example : art24RecognitionSatisfied true true true = true := by decide
example : art24RecognitionSatisfied false false false = true := by decide

/- 原文
第二十五条　有下列行为之一的，依照《中华人民共和国国防教育法》的有关规定处理:
（一）拒不开展国防教育活动的；
（二）挪用、克扣国防教育经费的；
（三）干扰、妨碍国防教育工作和活动秩序的；
（四）负责国防教育的国家工作人员玩忽职守、滥用职权、徇私舞弊的。
-/

/- 第二项经费处理事由。挪用或克扣经费任一成立，即属于按所引法律处理的事由 -/
def art25FundingReferral (diversion withholding : Bool) : Bool := diversion || withholding

theorem art25WithholdingSuffices (diversion : Bool) :
    art25FundingReferral diversion true = true := by
  cases diversion <;> decide

example : art25FundingReferral true false = true := by decide
example : art25FundingReferral false false = false := by decide

/- 原文
第二十六条　本条例自2011年3月1日起施行。
PAGE
- 1 -
-/

/- 施行日期。原文规定自2011年3月1日起施行，采用年月日的八位十进制编码 -/
def art26StartReached (date : Nat) : Bool := decide (20110301 ≤ date)

theorem art26StartIncluded : art26StartReached 20110301 = true := by decide

example : art26StartReached 20110228 = false := by decide
example : art26StartReached 20110302 = true := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市国防教育条例»
