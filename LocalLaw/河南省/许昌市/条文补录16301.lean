import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第五十一条（节选）　本条例下列用语的含义是：（一）本条例所称城市设计，是指对城市体型和空间环境所做的整体构思和安排，是从整体平面和立体空间上落实城市规划、指导建筑设计、塑造城市特色风貌的手段。（二）本条例所称规划管理单元，是指按照城市功能、行政街道界限、天然地理界线、行政界线等因素划定的、由多个规划地块组成的规划管理范围。
按引导语核对前两项的归属
-/
def check_751fefcb07a5_51 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "本条例所称城市设计，是指对城市体型和空间环境所做的整体构思和安排，是从整体平面和立体空间上落实城市规划、指导建筑设计、塑造城市特色风貌的手段", "本条例所称规划管理单元，是指按照城市功能、行政街道界限、天然地理界线、行政界线等因素划定的、由多个规划地块组成的规划管理范围"⟩
theorem rule_751fefcb07a5_51 (e : Evidence) (i : Position) :
    review check_751fefcb07a5_51 e i = .listed ↔
    e.applies check_751fefcb07a5_51 i (words check_751fefcb07a5_51 i) = .yes ∧
    e.fact check_751fefcb07a5_51 i (words check_751fefcb07a5_51 i) = .yes :=
  positive_iff check_751fefcb07a5_51 e i
example : tests check_751fefcb07a5_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第八条（节选）　公民应当维护公共秩序，遵守下列规定：（一）言语文明，礼貌待人；（二）在公园、广场、饭店等人流密集场所和乘坐公共交通工具时不赤胸裸背，不脱鞋晾脚；
按引导语核对前两项义务
-/
def check_f5baf8e9b95c_8 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列规定", .must, "言语文明，礼貌待人", "在公园、广场、饭店等人流密集场所和乘坐公共交通工具时不赤胸裸背，不脱鞋晾脚"⟩
theorem rule_f5baf8e9b95c_8 (e : Evidence) (i : Position) :
    review check_f5baf8e9b95c_8 e i = .fulfilled ↔
    e.applies check_f5baf8e9b95c_8 i (words check_f5baf8e9b95c_8 i) = .yes ∧
    e.fact check_f5baf8e9b95c_8 i (words check_f5baf8e9b95c_8 i) = .yes :=
  positive_iff check_f5baf8e9b95c_8 e i
example : tests check_f5baf8e9b95c_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第二十七条（节选）　生态环境主管部门、其他负有机动车和非道路移动机械排气污染防治监督管理职责的部门及其工作人员，有下列行为之一，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对排放检验机构不按照规范进行排放检验，未依法采取监督管理措施的；（二）对维修单位不按照有关技术规范进行维修，未依法采取监督管理措施的；
按引导语核对前两项的归属
-/
def check_52e7d72d2274_27 : Rule :=
  ⟨"生态环境主管部门、其他负有机动车和非道路移动机械排气污染防治监督管理职责的部门及其工作人员，有下列行为之一，由其上级主管部门或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对排放检验机构不按照规范进行排放检验，未依法采取监督管理措施的", "对维修单位不按照有关技术规范进行维修，未依法采取监督管理措施的"⟩
theorem rule_52e7d72d2274_27 (e : Evidence) (i : Position) :
    review check_52e7d72d2274_27 e i = .listed ↔
    e.applies check_52e7d72d2274_27 i (words check_52e7d72d2274_27 i) = .yes ∧
    e.fact check_52e7d72d2274_27 i (words check_52e7d72d2274_27 i) = .yes :=
  positive_iff check_52e7d72d2274_27 e i
example : tests check_52e7d72d2274_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
