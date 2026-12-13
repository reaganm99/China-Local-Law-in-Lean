import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第二十条（节选）　生产经营单位应当建立重大危险源管理制度，对重大危险源采取下列措施进行管理：（一）及时登记、建档；（二）定期检测、评估；
按引导语核对前两项义务
-/
def check_0919c8706069_20 : Rule :=
  ⟨"生产经营单位应当建立重大危险源管理制度，对重大危险源采取下列措施进行管理", .must, "及时登记、建档", "定期检测、评估"⟩
theorem rule_0919c8706069_20 (e : Evidence) (i : Position) :
    review check_0919c8706069_20 e i = .fulfilled ↔
    e.applies check_0919c8706069_20 i (words check_0919c8706069_20 i) = .yes ∧
    e.fact check_0919c8706069_20 i (words check_0919c8706069_20 i) = .yes :=
  positive_iff check_0919c8706069_20 e i
example : tests check_0919c8706069_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十六条（节选）　钢铁生产企业应当具备有关法律、法规规定的安全生产条件，严格执行国家标准和行业标准，并符合下列要求：（一）办公、休息等场所应当与生产区域保持足够的安全距离；（二）使用符合规定的起重吊装设备，并定期检查设备；
按引导语核对前两项义务
-/
def check_0919c8706069_36 : Rule :=
  ⟨"钢铁生产企业应当具备有关法律、法规规定的安全生产条件，严格执行国家标准和行业标准，并符合下列要求", .must, "办公、休息等场所应当与生产区域保持足够的安全距离", "使用符合规定的起重吊装设备，并定期检查设备"⟩
theorem rule_0919c8706069_36 (e : Evidence) (i : Position) :
    review check_0919c8706069_36 e i = .fulfilled ↔
    e.applies check_0919c8706069_36 i (words check_0919c8706069_36 i) = .yes ∧
    e.fact check_0919c8706069_36 i (words check_0919c8706069_36 i) = .yes :=
  positive_iff check_0919c8706069_36 e i
example : tests check_0919c8706069_36 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第二十一条（节选）　物料堆放场所应当符合下列扬尘污染防治要求：（一）划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁。（二）地面进行硬化处理。
按引导语核对前两项义务
-/
def check_7cea6337b33b_21 : Rule :=
  ⟨"物料堆放场所应当符合下列扬尘污染防治要求", .must, "划分物料堆放区域和道路的界限，及时清除散落的物料，保持物料堆放区域和道路整洁", "地面进行硬化处理"⟩
theorem rule_7cea6337b33b_21 (e : Evidence) (i : Position) :
    review check_7cea6337b33b_21 e i = .fulfilled ↔
    e.applies check_7cea6337b33b_21 i (words check_7cea6337b33b_21 i) = .yes ∧
    e.fact check_7cea6337b33b_21 i (words check_7cea6337b33b_21 i) = .yes :=
  positive_iff check_7cea6337b33b_21 e i
example : tests check_7cea6337b33b_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第十八条（节选）　公民应当维护公共秩序，践行下列行为规范：（一）在公共场所着装整洁得体，举止文明，不说脏话；（二）等候服务时依次排队，乘用电梯时先出后进，行经楼梯或者天桥、地下通道等过街设施时靠右侧通过；
按引导语核对前两项的归属
-/
def check_cee220edd7db_18 : Rule :=
  ⟨"公民应当维护公共秩序，践行下列行为规范", .member, "在公共场所着装整洁得体，举止文明，不说脏话", "等候服务时依次排队，乘用电梯时先出后进，行经楼梯或者天桥、地下通道等过街设施时靠右侧通过"⟩
theorem rule_cee220edd7db_18 (e : Evidence) (i : Position) :
    review check_cee220edd7db_18 e i = .listed ↔
    e.applies check_cee220edd7db_18 i (words check_cee220edd7db_18 i) = .yes ∧
    e.fact check_cee220edd7db_18 i (words check_cee220edd7db_18 i) = .yes :=
  positive_iff check_cee220edd7db_18 e i
example : tests check_cee220edd7db_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第十四条（节选）　在物业管理活动中，业主享有下列权利：（一）接受物业服务人按照物业服务合同约定提供的服务；（二）提议召开业主大会会议，并就物业管理的有关事项提出建议；
按引导语核对前两项的归属
-/
def check_f185a5f37f86_14 : Rule :=
  ⟨"在物业管理活动中，业主享有下列权利", .member, "接受物业服务人按照物业服务合同约定提供的服务", "提议召开业主大会会议，并就物业管理的有关事项提出建议"⟩
theorem rule_f185a5f37f86_14 (e : Evidence) (i : Position) :
    review check_f185a5f37f86_14 e i = .listed ↔
    e.applies check_f185a5f37f86_14 i (words check_f185a5f37f86_14 i) = .yes ∧
    e.fact check_f185a5f37f86_14 i (words check_f185a5f37f86_14 i) = .yes :=
  positive_iff check_f185a5f37f86_14 e i
example : tests check_f185a5f37f86_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第四十一条（节选）　物业服务人应当在物业管理区域内显著位置和物业管理公共服务平台向全体业主公示下列信息：（一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；（二）物业管理区域的四至界限以及附图；
按引导语核对前两项的归属
-/
def check_f185a5f37f86_41 : Rule :=
  ⟨"物业服务人应当在物业管理区域内显著位置和物业管理公共服务平台向全体业主公示下列信息", .member, "物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话", "物业管理区域的四至界限以及附图"⟩
theorem rule_f185a5f37f86_41 (e : Evidence) (i : Position) :
    review check_f185a5f37f86_41 e i = .listed ↔
    e.applies check_f185a5f37f86_41 i (words check_f185a5f37f86_41 i) = .yes ∧
    e.fact check_f185a5f37f86_41 i (words check_f185a5f37f86_41 i) = .yes :=
  positive_iff check_f185a5f37f86_41 e i
example : tests check_f185a5f37f86_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第四十九条（节选）　物业管理区域内禁止下列行为：（一）擅自改变物业的规划用途；（二）违法搭建建筑物、构筑物，破坏或者擅自改变房屋外观；
按引导语核对前两项禁止事项
-/
def check_f185a5f37f86_49 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "擅自改变物业的规划用途", "违法搭建建筑物、构筑物，破坏或者擅自改变房屋外观"⟩
theorem rule_f185a5f37f86_49 (e : Evidence) (i : Position) :
    review check_f185a5f37f86_49 e i = .prohibited ↔
    e.applies check_f185a5f37f86_49 i (words check_f185a5f37f86_49 i) = .yes ∧
    e.fact check_f185a5f37f86_49 i (words check_f185a5f37f86_49 i) = .yes :=
  positive_iff check_f185a5f37f86_49 e i
example : tests check_f185a5f37f86_49 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第五十二条（节选）　物业保修期届满后，发生下列危及房屋安全的情形之一，需要立即对住宅物业共用部位、共用设施设备进行应急维修、更新和改造的，业主大会或者业主委员会可以依法申请使用住宅专项维修资金：（一）外墙、屋面防水损坏造成渗漏的；（二）电梯故障危及人身安全的；
按引导语核对前两项的归属
-/
def check_f185a5f37f86_52 : Rule :=
  ⟨"物业保修期届满后，发生下列危及房屋安全的情形之一，需要立即对住宅物业共用部位、共用设施设备进行应急维修、更新和改造的，业主大会或者业主委员会可以依法申请使用住宅专项维修资金", .member, "外墙、屋面防水损坏造成渗漏的", "电梯故障危及人身安全的"⟩
theorem rule_f185a5f37f86_52 (e : Evidence) (i : Position) :
    review check_f185a5f37f86_52 e i = .listed ↔
    e.applies check_f185a5f37f86_52 i (words check_f185a5f37f86_52 i) = .yes ∧
    e.fact check_f185a5f37f86_52 i (words check_f185a5f37f86_52 i) = .yes :=
  positive_iff check_f185a5f37f86_52 e i
example : tests check_f185a5f37f86_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
