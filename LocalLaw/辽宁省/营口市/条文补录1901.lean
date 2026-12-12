import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第九条（节选）　鼓励行业协会、商会等社会组织结合自身优势，做好人才的沟通、联络、推荐、服务等工作。
政策表述与事项
-/
def check_cb17a89e187d_9 : Rule := ⟨"", [.encourage], .none, "行业协会、商会等社会组织结合自身优势，做好人才的沟通、联络、推荐、服务等工作"⟩
theorem rule_cb17a89e187d_9 (e : Evidence) (cs : List Claim) :
    review check_cb17a89e187d_9 e cs = .matchesText ↔ applies check_cb17a89e187d_9 e cs :=
  matches_iff check_cb17a89e187d_9 e cs
example : tests check_cb17a89e187d_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三十五条（节选）　支持科研单位按照规定自主使用、处置科研成果，自主分配收益，提高职务发明成果转让收益用于奖励科技成果完成人的比例。
政策表述与事项
-/
def check_cb17a89e187d_35 : Rule := ⟨"", [.support], .none, "科研单位按照规定自主使用、处置科研成果，自主分配收益，提高职务发明成果转让收益用于奖励科技成果完成人的比例"⟩
theorem rule_cb17a89e187d_35 (e : Evidence) (cs : List Claim) :
    review check_cb17a89e187d_35 e cs = .matchesText ↔ applies check_cb17a89e187d_35 e cs :=
  matches_iff check_cb17a89e187d_35 e cs
example : tests check_cb17a89e187d_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第三十八条（节选）　鼓励各类人力资源服务机构、职业培训机构和从事人才交流的民间机构等社会组织，为人才提供个性化和多样化服务。
政策表述与事项
-/
def check_cb17a89e187d_38 : Rule := ⟨"", [.encourage], .none, "各类人力资源服务机构、职业培训机构和从事人才交流的民间机构等社会组织，为人才提供个性化和多样化服务"⟩
theorem rule_cb17a89e187d_38 (e : Evidence) (cs : List Claim) :
    review check_cb17a89e187d_38 e cs = .matchesText ↔ applies check_cb17a89e187d_38 e cs :=
  matches_iff check_cb17a89e187d_38 e cs
example : tests check_cb17a89e187d_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第二十一条（节选）　引导和鼓励各类创新载体与天使投资、创业投资相结合，加速载体孵化。
政策表述与事项
-/
def check_f29c50d73e8b_21 : Rule := ⟨"", [.guide, .encourage], .none, "各类创新载体与天使投资、创业投资相结合，加速载体孵化"⟩
theorem rule_f29c50d73e8b_21 (e : Evidence) (cs : List Claim) :
    review check_f29c50d73e8b_21 e cs = .matchesText ↔ applies check_f29c50d73e8b_21 e cs :=
  matches_iff check_f29c50d73e8b_21 e cs
example : tests check_f29c50d73e8b_21 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十八条（节选）　支持农村特困人员供养设施转型升级，逐步发展成为普惠开放型、护理型、互助性、区域性农村养老服务中心，提升农村养老服务水平。
政策表述与事项
-/
def check_55da72512b7b_28 : Rule := ⟨"", [.support], .none, "农村特困人员供养设施转型升级，逐步发展成为普惠开放型、护理型、互助性、区域性农村养老服务中心，提升农村养老服务水平"⟩
theorem rule_55da72512b7b_28 (e : Evidence) (cs : List Claim) :
    review check_55da72512b7b_28 e cs = .matchesText ↔ applies check_55da72512b7b_28 e cs :=
  matches_iff check_55da72512b7b_28 e cs
example : tests check_55da72512b7b_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十四条（节选）　鼓励和支持老年文化团体和演出队伍交流展示，组织开展各类适合老年人的体育赛事活动，丰富老年文体服务。
政策表述与事项
-/
def check_55da72512b7b_54 : Rule := ⟨"", [.encourage, .support], .none, "老年文化团体和演出队伍交流展示，组织开展各类适合老年人的体育赛事活动，丰富老年文体服务"⟩
theorem rule_55da72512b7b_54 (e : Evidence) (cs : List Claim) :
    review check_55da72512b7b_54 e cs = .matchesText ↔ applies check_55da72512b7b_54 e cs :=
  matches_iff check_55da72512b7b_54 e cs
example : tests check_55da72512b7b_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第六十一条（节选）　支持养老服务领域志愿服务组织建设，建立健全志愿服务时间记录、储蓄、回馈等激励机制，通过积分兑换、荣誉表彰等方式，增强志愿者参与养老服务的积极性。
政策表述与事项
-/
def check_55da72512b7b_61 : Rule := ⟨"", [.support], .none, "养老服务领域志愿服务组织建设，建立健全志愿服务时间记录、储蓄、回馈等激励机制，通过积分兑换、荣誉表彰等方式，增强志愿者参与养老服务的积极性"⟩
theorem rule_55da72512b7b_61 (e : Evidence) (cs : List Claim) :
    review check_55da72512b7b_61 e cs = .matchesText ↔ applies check_55da72512b7b_61 e cs :=
  matches_iff check_55da72512b7b_61 e cs
example : tests check_55da72512b7b_61 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第七条（节选）　鼓励单位和个人采用设立环卫驿站等方式，为环卫工人提供休息、饮水等服务。
政策表述与事项
-/
def check_b26aa68bdaf5_7 : Rule := ⟨"", [.encourage], .none, "单位和个人采用设立环卫驿站等方式，为环卫工人提供休息、饮水等服务"⟩
theorem rule_b26aa68bdaf5_7 (e : Evidence) (cs : List Claim) :
    review check_b26aa68bdaf5_7 e cs = .matchesText ↔ applies check_b26aa68bdaf5_7 e cs :=
  matches_iff check_b26aa68bdaf5_7 e cs
example : tests check_b26aa68bdaf5_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第二十五条（节选）　支持家政服务机构举办家政服务培训学校，发展产教融合型家政服务机构。
政策表述与事项
-/
def check_fe5edb0236a4_25 : Rule := ⟨"", [.support], .none, "家政服务机构举办家政服务培训学校，发展产教融合型家政服务机构"⟩
theorem rule_fe5edb0236a4_25 (e : Evidence) (cs : List Claim) :
    review check_fe5edb0236a4_25 e cs = .matchesText ↔ applies check_fe5edb0236a4_25 e cs :=
  matches_iff check_fe5edb0236a4_25 e cs
example : tests check_fe5edb0236a4_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885
原文节选
第二十四条（节选）　鼓励和支持公民采取合法方式进行见义勇为，奖励和保护见义勇为人员，并在需要时为其提供法律援助。
政策表述与事项
-/
def check_1af973c245bb_24 : Rule := ⟨"", [.encourage, .support], .none, "公民采取合法方式进行见义勇为，奖励和保护见义勇为人员，并在需要时为其提供法律援助"⟩
theorem rule_1af973c245bb_24 (e : Evidence) (cs : List Claim) :
    review check_1af973c245bb_24 e cs = .matchesText ↔ applies check_1af973c245bb_24 e cs :=
  matches_iff check_1af973c245bb_24 e cs
example : tests check_1af973c245bb_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第七条（节选）　鼓励物业服务管理向社会化、专业化、市场化、信息化、智能化方向发展，采用互联网、物联网等技术，提高物业管理水平和服务质量。
政策表述与事项
-/
def check_c3e7ee6c0924_7 : Rule := ⟨"", [.encourage], .none, "物业服务管理向社会化、专业化、市场化、信息化、智能化方向发展，采用互联网、物联网等技术，提高物业管理水平和服务质量"⟩
theorem rule_c3e7ee6c0924_7 (e : Evidence) (cs : List Claim) :
    review check_c3e7ee6c0924_7 e cs = .matchesText ↔ applies check_c3e7ee6c0924_7 e cs :=
  matches_iff check_c3e7ee6c0924_7 e cs
example : tests check_c3e7ee6c0924_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第四十八条（节选）　鼓励老旧住宅区依法通过业主自筹、引入社会资本、政府补助等方式筹集资金，用于改建物业服务用房、加装电梯、增设车辆停放场所等设施。
政策表述与事项
-/
def check_c3e7ee6c0924_48 : Rule := ⟨"", [.encourage], .none, "老旧住宅区依法通过业主自筹、引入社会资本、政府补助等方式筹集资金，用于改建物业服务用房、加装电梯、增设车辆停放场所等设施"⟩
theorem rule_c3e7ee6c0924_48 (e : Evidence) (cs : List Claim) :
    review check_c3e7ee6c0924_48 e cs = .matchesText ↔ applies check_c3e7ee6c0924_48 e cs :=
  matches_iff check_c3e7ee6c0924_48 e cs
example : tests check_c3e7ee6c0924_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
