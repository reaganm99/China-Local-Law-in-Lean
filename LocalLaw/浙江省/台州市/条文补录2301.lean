import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《台州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
原文节选
第二十条（节选）　电力、通讯、有线电视等管线，应当按照有关规定设置，并符合城市容貌标准，
并列行为核对
-/
def check_4a0e015fb313_20 : Rule := ⟨"电力、通讯、有线电视等管线，", "按照有关规定设置", .none, "符合城市容貌标准"⟩
theorem rule_4a0e015fb313_20 (e : Evidence) :
    review check_4a0e015fb313_20 e = .met ↔ fulfilled check_4a0e015fb313_20 e :=
  met_iff check_4a0e015fb313_20 e
example : tests check_4a0e015fb313_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第三十九条（节选）　城市轨道交通建设单位和运营单位应当分别履行城市轨道交通建设、运营安全的主体责任，建立健全安全责任体系，并按照有关规定完善风险分级管控和隐患排查治理双重预防机制。
并列行为核对
-/
def check_b709531ec42e_39 : Rule := ⟨"城市轨道交通建设单位和运营单位", "分别履行城市轨道交通建设、运营安全的主体责任，建立健全安全责任体系", .none, "按照有关规定完善风险分级管控和隐患排查治理双重预防机制"⟩
theorem rule_b709531ec42e_39 (e : Evidence) :
    review check_b709531ec42e_39 e = .met ↔ fulfilled check_b709531ec42e_39 e :=
  met_iff check_b709531ec42e_39 e
example : tests check_b709531ec42e_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第八条（节选）　突发事件应对期间，街道办事处、乡（镇）人民政府应当组织落实上级政府依法采取的各项应急措施，指导物业服务人开展相应级别的应对工作，并给予物资和资金支持。
并列行为核对
-/
def check_2a6797460486_8 : Rule := ⟨"突发事件应对期间，街道办事处、乡（镇）人民政府", "组织落实上级政府依法采取的各项应急措施，指导物业服务人开展相应级别的应对工作", .none, "给予物资和资金支持"⟩
theorem rule_2a6797460486_8 (e : Evidence) :
    review check_2a6797460486_8 e = .met ↔ fulfilled check_2a6797460486_8 e :=
  met_iff check_2a6797460486_8 e
example : tests check_2a6797460486_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
