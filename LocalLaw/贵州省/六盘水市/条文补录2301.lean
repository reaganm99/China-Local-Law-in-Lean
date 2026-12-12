import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第十七条（节选）　城镇污水集中处理设施的运营单位应当按照国家和省的有关规定运行污水处理设施、检测进出水水质，并对出水水质负责，
并列行为核对
-/
def check_e150380bf383_17 : Rule := ⟨"城镇污水集中处理设施的运营单位", "按照国家和省的有关规定运行污水处理设施、检测进出水水质", .none, "对出水水质负责"⟩
theorem rule_e150380bf383_17 (e : Evidence) :
    review check_e150380bf383_17 e = .met ↔ fulfilled check_e150380bf383_17 e :=
  met_iff check_e150380bf383_17 e
example : tests check_e150380bf383_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第二十七条（节选）　主任会议、市人民政府、市人民代表大会各专门委员会提出的法规案，应当分别先经主任会议、市人民政府常务会议、市人民代表大会各专门委员会会议讨论通过，并提交提请审议的议案。
并列行为核对
-/
def check_d653614b330a_27 : Rule := ⟨"主任会议、市人民政府、市人民代表大会各专门委员会提出的法规案，", "分别先经主任会议、市人民政府常务会议、市人民代表大会各专门委员会会议讨论通过", .none, "提交提请审议的议案"⟩
theorem rule_d653614b330a_27 (e : Evidence) :
    review check_d653614b330a_27 e = .met ↔ fulfilled check_d653614b330a_27 e :=
  met_iff check_d653614b330a_27 e
example : tests check_d653614b330a_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_d653614b330a_42 : Rule := ⟨"列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_d653614b330a_42 (e : Evidence) :
    review check_d653614b330a_42 e = .met ↔ fulfilled check_d653614b330a_42 e :=
  met_iff check_d653614b330a_42 e
example : tests check_d653614b330a_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第五十一条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_d653614b330a_51 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_d653614b330a_51 (e : Evidence) :
    review check_d653614b330a_51 e = .met ↔ fulfilled check_d653614b330a_51 e :=
  met_iff check_d653614b330a_51 e
example : tests check_d653614b330a_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第十八条（节选）　县级人民政府城乡规划主管部门和乡、镇人民政府应当结合村寨实际编制农村居民建房通用图集，向村民无偿提供并推广使用。
并列行为核对
-/
def check_772b33a82ed0_18 : Rule := ⟨"县级人民政府城乡规划主管部门和乡、镇人民政府", "结合村寨实际编制农村居民建房通用图集，向村民无偿提供", .none, "推广使用"⟩
theorem rule_772b33a82ed0_18 (e : Evidence) :
    review check_772b33a82ed0_18 e = .met ↔ fulfilled check_772b33a82ed0_18 e :=
  met_iff check_772b33a82ed0_18 e
example : tests check_772b33a82ed0_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
