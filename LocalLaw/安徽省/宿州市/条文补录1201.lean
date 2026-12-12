import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文节选
第四条（节选）　学校、医疗卫生机构等单位应当定期开展吸烟危害和控制吸烟的宣传教育。
周期办理
-/
def check_e0afbd5dfaa8_4 : Rule := ⟨.period, "学校、医疗卫生机构等单位", "定期", "开展吸烟危害和控制吸烟的宣传教育"⟩
theorem rule_e0afbd5dfaa8_4 (e : Evidence) :
    review check_e0afbd5dfaa8_4 e = .complete ↔ fulfilled check_e0afbd5dfaa8_4 e :=
  complete_iff check_e0afbd5dfaa8_4 e
example : tests check_e0afbd5dfaa8_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第九条（节选）　综合公园、历史名园等对景观有较高要求的公园，自然资源和规划部门应当会同同级城市管理等有关部门组织编制公园控制性详细规划，
会同办理
-/
def check_ad63e44c3c02_9 : Rule := ⟨.joint, "综合公园、历史名园等对景观有较高要求的公园，自然资源和规划部门", "会同同级城市管理等有关部门", "组织编制公园控制性详细规划"⟩
theorem rule_ad63e44c3c02_9 (e : Evidence) :
    review check_ad63e44c3c02_9 e = .complete ↔ fulfilled check_ad63e44c3c02_9 e :=
  complete_iff check_ad63e44c3c02_9 e
example : tests check_ad63e44c3c02_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第十六条（节选）　因施工影响公园景观或者造成各类设施损毁的，施工结束后应当及时恢复原状。
及时办理
-/
def check_ad63e44c3c02_16 : Rule := ⟨.time, "因施工影响公园景观或者造成各类设施损毁的，施工结束后", "及时", "恢复原状"⟩
theorem rule_ad63e44c3c02_16 (e : Evidence) :
    review check_ad63e44c3c02_16 e = .complete ↔ fulfilled check_ad63e44c3c02_16 e :=
  complete_iff check_ad63e44c3c02_16 e
example : tests check_ad63e44c3c02_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十条（节选）　施工单位应当及时清运建筑垃圾，
及时办理
-/
def check_14f988fc7124_20 : Rule := ⟨.time, "施工单位", "及时", "清运建筑垃圾"⟩
theorem rule_14f988fc7124_20 (e : Evidence) :
    review check_14f988fc7124_20 e = .complete ↔ fulfilled check_14f988fc7124_20 e :=
  complete_iff check_14f988fc7124_20 e
example : tests check_14f988fc7124_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第十四条（节选）　市、埇桥区人民政府应当根据法律、法规和国家、省有关规定制定具体措施，
依指定依据办理
-/
def check_0f1cb2e3f6ed_14 : Rule := ⟨.basis, "市、埇桥区人民政府", "根据法律、法规和国家、省有关规定", "制定具体措施"⟩
theorem rule_0f1cb2e3f6ed_14 (e : Evidence) :
    review check_0f1cb2e3f6ed_14 e = .complete ↔ fulfilled check_0f1cb2e3f6ed_14 e :=
  complete_iff check_0f1cb2e3f6ed_14 e
example : tests check_0f1cb2e3f6ed_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第三十四条（节选）　对造成或者可能造成饮用水水源地污染的突发事件，所在地人民政府应当立即启动相应的应急预案，
立即办理
-/
def check_3287b0b949c7_34 : Rule := ⟨.time, "对造成或者可能造成饮用水水源地污染的突发事件，所在地人民政府", "立即", "启动相应的应急预案"⟩
theorem rule_3287b0b949c7_34 (e : Evidence) :
    review check_3287b0b949c7_34 e = .complete ↔ fulfilled check_3287b0b949c7_34 e :=
  complete_iff check_3287b0b949c7_34 e
example : tests check_3287b0b949c7_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第十条（节选）　对新型农业经营主体或者农村集体经济组织自主组织实施的高标准农田建设项目，县（区）人民政府农业农村部门应当按照有关规定进行指导、监督。
依指定依据办理
-/
def check_0245da39adc3_10 : Rule := ⟨.basis, "对新型农业经营主体或者农村集体经济组织自主组织实施的高标准农田建设项目，县（区）人民政府农业农村部门", "按照有关规定", "进行指导、监督"⟩
theorem rule_0245da39adc3_10 (e : Evidence) :
    review check_0245da39adc3_10 e = .complete ↔ fulfilled check_0245da39adc3_10 e :=
  complete_iff check_0245da39adc3_10 e
example : tests check_0245da39adc3_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
