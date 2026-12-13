import Std

/- 《遵义市违法建设治理条例》
遵义市人民代表大会常务委员会 · 索引公布日 2023-12-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
-/

namespace LocalLaw.«贵州省».«遵义市».«遵义市违法建设治理条例»

/- 原文
第二十二条　自然资源主管部门和乡镇人民政府在查处违法建设工作中，涉及本条例第二十一条第二项、第三项规定的重大复杂、状况不明确的情形，可以以函件方式向住房城乡建设、生态环境、交通运输、应急管理、人民防空、河道管理、文物保护等相关部门和机构提出技术协助请求，相关部门和机构应当及时办理回复。
-/

/- 函件请求技术协助。对查处机关就第二十一条相关情形提出的技术协助函，核对及时答复要求。 -/
def timelyReplyRequired (eligibleAuthority coveredCase byLetter : Bool) : Bool :=
  eligibleAuthority && coveredCase && byLetter
theorem eligible_letter_triggers_reply : timelyReplyRequired true true true = true := rfl
example : timelyReplyRequired true false true = false := rfl
example : timelyReplyRequired false true true = false := rfl

/- 原文
第二十三条　2008年1月1日《中华人民共和国城乡规划法》实施以前已经建成的建（构）筑物是否属于违法建（构）筑物，依照建设当时施行的法律、法规的规定予以认定。
-/

/- 既有建构筑物的认定规则。用八位公历日期比较是否在二零零八年一月一日前建成。 -/
def applyConstructionTimeLaw (completionDate : Nat) : Bool :=
  decide (completionDate < 20080101)
theorem cutoff_day_outside_historical_rule : applyConstructionTimeLaw 20080101 = false := rfl
example : applyConstructionTimeLaw 20071231 = true := rfl
example : applyConstructionTimeLaw 20080102 = false := rfl

end LocalLaw.«贵州省».«遵义市».«遵义市违法建设治理条例»
