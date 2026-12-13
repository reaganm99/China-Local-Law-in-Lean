import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第三十四条（节选）　违反本办法规定，进入未开放文物保护单位参观、旅游、探险的，或者未经同意擅自进入未开放文物保护单位进行科研考察活动的，由县级以上人民政府文物行政部门责令改正，
责令事项核对
-/
def check_65f87b0c8753_34 : Rule := ⟨"违反本办法规定，进入未开放文物保护单位参观、旅游、探险的，或者未经同意擅自进入未开放文物保护单位进行科研考察活动的", "县级以上人民政府文物行政部门", "", .unmarked, "改正"⟩
theorem rule_65f87b0c8753_34 (e : Evidence) :
    review check_65f87b0c8753_34 e = .matched ↔ matched check_65f87b0c8753_34 e :=
  matched_iff check_65f87b0c8753_34 e
example : tests check_65f87b0c8753_34 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十七条（节选）　信息网络服务提供者未落实信息安全管理主体责任，未健全内容审核制度，未落实安全技术保护的，由自治区网信主管部门责令改正，
责令事项核对
-/
def check_9f36dea8153e_17 : Rule := ⟨"信息网络服务提供者未落实信息安全管理主体责任，未健全内容审核制度，未落实安全技术保护的", "自治区网信主管部门", "", .unmarked, "改正"⟩
theorem rule_9f36dea8153e_17 (e : Evidence) :
    review check_9f36dea8153e_17 e = .matched ↔ matched check_9f36dea8153e_17 e :=
  matched_iff check_9f36dea8153e_17 e
example : tests check_9f36dea8153e_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十四条（节选）　违反本条例第十七条规定情形之一的，由县级以上人民政府市场监督管理部门责令改正，
责令事项核对
-/
def check_60dd0b435128_44 : Rule := ⟨"违反本条例第十七条规定情形之一的", "县级以上人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_60dd0b435128_44 (e : Evidence) :
    review check_60dd0b435128_44 e = .matched ↔ matched check_60dd0b435128_44 e :=
  matched_iff check_60dd0b435128_44 e
example : tests check_60dd0b435128_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
