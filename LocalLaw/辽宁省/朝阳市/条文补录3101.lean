import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十四条（节选）　必要时，法制委员会可以组织专家对立法规划和立法计划草案进行论证，
可选组织及规划
-/
def check_a4c7a87c16d3_14 : Rule := ⟨"必要时，法制委员会", some "必要时", none, .organization, "组织", "专家对立法规划和立法计划草案进行论证"⟩
theorem rule_a4c7a87c16d3_14 (e : Evidence) (c : Claim) :
    review check_a4c7a87c16d3_14 e c = .supported ↔ supported check_a4c7a87c16d3_14 e c :=
  supported_iff check_a4c7a87c16d3_14 e c
example : tests check_a4c7a87c16d3_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十六条（节选）　提案人可以委托有关专家、教学科研单位、社会团体起草。
可选委托、授权及邀请
-/
def check_a4c7a87c16d3_16 : Rule := ⟨"提案人", none, none, .entrust, "委托", "有关专家、教学科研单位、社会团体起草"⟩
theorem rule_a4c7a87c16d3_16 (e : Evidence) (c : Claim) :
    review check_a4c7a87c16d3_16 e c = .supported ↔ supported check_a4c7a87c16d3_16 e c :=
  supported_iff check_a4c7a87c16d3_16 e c
example : tests check_a4c7a87c16d3_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第二十三条（节选）　专门委员会和常务委员会进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_a4c7a87c16d3_23 : Rule := ⟨"专门委员会和常务委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_a4c7a87c16d3_23 (e : Evidence) (c : Claim) :
    review check_a4c7a87c16d3_23 e c = .supported ↔ supported check_a4c7a87c16d3_23 e c :=
  supported_iff check_a4c7a87c16d3_23 e c
example : tests check_a4c7a87c16d3_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a4c7a87c16d3_28 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a4c7a87c16d3_28 (e : Evidence) (c : Claim) :
    review check_a4c7a87c16d3_28 e c = .supported ↔ supported check_a4c7a87c16d3_28 e c :=
  supported_iff check_a4c7a87c16d3_28 e c
example : tests check_a4c7a87c16d3_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由市人民代表大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议后作出决定，
可选委托、授权及邀请
-/
def check_a4c7a87c16d3_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由市人民代表大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议后作出决定"⟩
theorem rule_a4c7a87c16d3_30 (e : Evidence) (c : Claim) :
    review check_a4c7a87c16d3_30 e c = .supported ↔ supported check_a4c7a87c16d3_30 e c :=
  supported_iff check_a4c7a87c16d3_30 e c
example : tests check_a4c7a87c16d3_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第五十五条（节选）　地方性法规草案表决稿交付常务委员会表决前，主任会议根据常务委员会会议审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_a4c7a87c16d3_55 : Rule := ⟨"地方性法规草案表决稿交付常务委员会表决前，主任会议根据常务委员会会议审议情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_a4c7a87c16d3_55 (e : Evidence) (c : Claim) :
    review check_a4c7a87c16d3_55 e c = .supported ↔ supported check_a4c7a87c16d3_55 e c :=
  supported_iff check_a4c7a87c16d3_55 e c
example : tests check_a4c7a87c16d3_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第五十六条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a4c7a87c16d3_56 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a4c7a87c16d3_56 (e : Evidence) (c : Claim) :
    review check_a4c7a87c16d3_56 e c = .supported ↔ supported check_a4c7a87c16d3_56 e c :=
  supported_iff check_a4c7a87c16d3_56 e c
example : tests check_a4c7a87c16d3_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第十三条（节选）　城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，以及待建土地、空闲厂区、桥下空间、边角空地等场所闲置的，可以设置临时公共停车场。
可选组织及规划
-/
def check_5464e99e9e12_13 : Rule := ⟨"城市道路规划红线外与建筑物外缘之间的非业主所有的开放式场地，以及待建土地、空闲厂区、桥下空间、边角空地等场所闲置的，", none, none, .organization, "设置", "临时公共停车场"⟩
theorem rule_5464e99e9e12_13 (e : Evidence) (c : Claim) :
    review check_5464e99e9e12_13 e c = .supported ↔ supported check_5464e99e9e12_13 e c :=
  supported_iff check_5464e99e9e12_13 e c
example : tests check_5464e99e9e12_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
