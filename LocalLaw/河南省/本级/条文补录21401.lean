import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第七条（节选）　代表享有法律规定的各项权利，履行法律规定的各项义务，接受原选区选民或者原选举单位的监督。
特定人享有权益或待遇的条件
-/
def check_f1c7849e8b92_7 : Rule :=
  ⟨"本条适用范围与共同条件", "代表", "", "法律规定的各项权利", .right⟩
theorem rule_f1c7849e8b92_7 (e : Evidence) :
    review check_f1c7849e8b92_7 e = outcome check_f1c7849e8b92_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1c7849e8b92_7.context = .yes ∧ e.party check_f1c7849e8b92_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1c7849e8b92_7.action = .yes ∧ qualification check_f1c7849e8b92_7 e = .yes :=
  review_iff check_f1c7849e8b92_7 e
example : tests check_f1c7849e8b92_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第四十四条（节选）　工伤职工凭工伤认定决定、劳动能力鉴定结论享受工伤保险待遇。
特定人享有权益或待遇的条件
-/
def check_8c347c7af640_44 : Rule :=
  ⟨"工伤职工凭工伤认定决定、劳动能力鉴定结论", "本分句依上下文确定的适用主体", "", "工伤保险待遇", .right⟩
theorem rule_8c347c7af640_44 (e : Evidence) :
    review check_8c347c7af640_44 e = outcome check_8c347c7af640_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_8c347c7af640_44.context = .yes ∧ e.party check_8c347c7af640_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8c347c7af640_44.action = .yes ∧ qualification check_8c347c7af640_44 e = .yes :=
  review_iff check_8c347c7af640_44 e
example : tests check_8c347c7af640_44 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十五条（节选）　物业服务企业依法享受国家和省有关现代服务业规定的优惠政策。
特定人享有权益或待遇的条件
-/
def check_f97e84ca3def_45 : Rule :=
  ⟨"物业服务企业依法", "本分句依上下文确定的适用主体", "", "国家和省有关现代服务业规定的优惠政策", .right⟩
theorem rule_f97e84ca3def_45 (e : Evidence) :
    review check_f97e84ca3def_45 e = outcome check_f97e84ca3def_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_f97e84ca3def_45.context = .yes ∧ e.party check_f97e84ca3def_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f97e84ca3def_45.action = .yes ∧ qualification check_f97e84ca3def_45 e = .yes :=
  review_iff check_f97e84ca3def_45 e
example : tests check_f97e84ca3def_45 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十五条（节选）　赡养人有义务耕种或者委托他人耕种老年人承包的土地，照管或者委托他人照管老年人的林木和牲畜等，收益归老年人所有。
特定人义务与承担记录
-/
def check_74d5716a033c_15 : Rule :=
  ⟨"赡养人", "本分句依上下文确定的适用主体", "", "耕种或者委托他人耕种老年人承包的土地，照管或者委托他人照管老年人的林木和牲畜等，收益归老年人所有", .duty⟩
theorem rule_74d5716a033c_15 (e : Evidence) :
    review check_74d5716a033c_15 e = outcome check_74d5716a033c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_74d5716a033c_15.context = .yes ∧ e.party check_74d5716a033c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74d5716a033c_15.action = .yes ∧ qualification check_74d5716a033c_15 e = .yes :=
  review_iff check_74d5716a033c_15 e
example : tests check_74d5716a033c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第三十八条（节选）　全日制技工院校中级工班、高级工班、预备技师（技师）班毕业生分别参照中专、大专、本科学历，在参加公务员招录、企业事业单位招聘以及确定工资薪酬、职称评定、职位晋升等方面享受相关待遇。
特定人享有权益或待遇的条件
-/
def check_04015588d653_38 : Rule :=
  ⟨"全日制技工院校中级工班、高级工班、预备技师（技师）班毕业生分别参照中专、大专、本科学历，在参加公务员招录、企业事业单位招聘以及确定工资薪酬、职称评定、职位晋升等方面", "本分句依上下文确定的适用主体", "", "相关待遇", .right⟩
theorem rule_04015588d653_38 (e : Evidence) :
    review check_04015588d653_38 e = outcome check_04015588d653_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_04015588d653_38.context = .yes ∧ e.party check_04015588d653_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_04015588d653_38.action = .yes ∧ qualification check_04015588d653_38 e = .yes :=
  review_iff check_04015588d653_38 e
example : tests check_04015588d653_38 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十一条（节选）　卫生行政部门及有关人员对有害作业单位提供的技术资料负有保密义务。
特定人义务与承担记录
-/
def check_4b98b7353f48_21 : Rule :=
  ⟨"本条适用范围与共同条件", "卫生行政部门及有关人员对有害作业单位提供的技术资料", "", "保密义务", .duty⟩
theorem rule_4b98b7353f48_21 (e : Evidence) :
    review check_4b98b7353f48_21 e = outcome check_4b98b7353f48_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b98b7353f48_21.context = .yes ∧ e.party check_4b98b7353f48_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b98b7353f48_21.action = .yes ∧ qualification check_4b98b7353f48_21 e = .yes :=
  review_iff check_4b98b7353f48_21 e
example : tests check_4b98b7353f48_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
