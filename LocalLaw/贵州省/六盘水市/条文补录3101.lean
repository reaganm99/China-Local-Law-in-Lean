import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第十五条（节选）　有关专门委员会和法制工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_d653614b330a_15 : Rule := ⟨"有关专门委员会和法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_d653614b330a_15 (e : Evidence) (c : Claim) :
    review check_d653614b330a_15 e c = .supported ↔ supported check_d653614b330a_15 e c :=
  supported_iff check_d653614b330a_15 e c
example : tests check_d653614b330a_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d653614b330a_21 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d653614b330a_21 (e : Evidence) (c : Claim) :
    review check_d653614b330a_21 e c = .supported ↔ supported check_d653614b330a_21 e c :=
  supported_iff check_d653614b330a_21 e c
example : tests check_d653614b330a_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第二十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进行审议、作出决定，
可选委托、授权及邀请
-/
def check_d653614b330a_22 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进行审议、作出决定"⟩
theorem rule_d653614b330a_22 (e : Evidence) (c : Claim) :
    review check_d653614b330a_22 e c = .supported ↔ supported check_d653614b330a_22 e c :=
  supported_iff check_d653614b330a_22 e c
example : tests check_d653614b330a_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第四十条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d653614b330a_40 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d653614b330a_40 (e : Evidence) (c : Claim) :
    review check_d653614b330a_40 e c = .supported ↔ supported check_d653614b330a_40 e c :=
  supported_iff check_d653614b330a_40 e c
example : tests check_d653614b330a_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第四十三条（节选）　主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_d653614b330a_43 : Rule := ⟨"主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_d653614b330a_43 (e : Evidence) (c : Claim) :
    review check_d653614b330a_43 e c = .supported ↔ supported check_d653614b330a_43 e c :=
  supported_iff check_d653614b330a_43 e c
example : tests check_d653614b330a_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十二条（节选）　二类保护城市山体保护范围内为限建区，经城市山体所在地县级行业主管部门批准，可以建设公共服务、城市景观、休闲旅游等项目。
可选组织及规划
-/
def check_32e302150251_12 : Rule := ⟨"二类保护城市山体保护范围内为限建区，经城市山体所在地县级行业主管部门批准，", some "经城市山体所在地县级行业主管部门批准", none, .organization, "建设", "公共服务、城市景观、休闲旅游等项目"⟩
theorem rule_32e302150251_12 (e : Evidence) (c : Claim) :
    review check_32e302150251_12 e c = .supported ↔ supported check_32e302150251_12 e c :=
  supported_iff check_32e302150251_12 e c
example : tests check_32e302150251_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十三条（节选）　县级人民政府可以组织对城市山体保护范围内的原有建筑物、构筑物或者设施进行综合改造，
可选组织及规划
-/
def check_32e302150251_13 : Rule := ⟨"县级人民政府", none, none, .organization, "组织", "对城市山体保护范围内的原有建筑物、构筑物或者设施进行综合改造"⟩
theorem rule_32e302150251_13 (e : Evidence) (c : Claim) :
    review check_32e302150251_13 e c = .supported ↔ supported check_32e302150251_13 e c :=
  supported_iff check_32e302150251_13 e c
example : tests check_32e302150251_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《六盘水市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06613adbe6d67
原文节选
第十五条（节选）　县级以上人民政府依据重污染天气的预警等级，及时启动应急预案，根据应急需要可以采取限制部分机动车行驶、部分非道路移动机械使用等应急措施，
可选办理方式
-/
def check_1967c8443af3_15 : Rule := ⟨"县级以上人民政府依据重污染天气的预警等级，及时启动应急预案，根据应急需要", none, none, .method, "采取", "限制部分机动车行驶、部分非道路移动机械使用等应急措施"⟩
theorem rule_1967c8443af3_15 (e : Evidence) (c : Claim) :
    review check_1967c8443af3_15 e c = .supported ↔ supported check_1967c8443af3_15 e c :=
  supported_iff check_1967c8443af3_15 e c
example : tests check_1967c8443af3_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
