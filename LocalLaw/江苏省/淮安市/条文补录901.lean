import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第九条（节选）　任何单位和个人有权对违法养犬行为进行劝阻、举报和投诉。
主体权利行使
-/
def check_325438a1a8eb_9 : Rule := ⟨.right, none, some "任何单位和个人", "对违法养犬行为进行劝阻、举报和投诉"⟩
theorem rule_325438a1a8eb_9 (x : Request) :
    basis check_325438a1a8eb_9 x = .entitled ↔ established check_325438a1a8eb_9 x :=
  basis_iff check_325438a1a8eb_9 x
example : tests check_325438a1a8eb_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6
原文节选
第二十四条（节选）　难以控制的，可以就地捕灭。
条件许可行为
-/
def check_325438a1a8eb_24 : Rule := ⟨.may, some "难以控制的", none, "就地捕灭"⟩
theorem rule_325438a1a8eb_24 (x : Request) :
    basis check_325438a1a8eb_24 x = .allowed ↔ established check_325438a1a8eb_24 x :=
  basis_iff check_325438a1a8eb_24 x
example : tests check_325438a1a8eb_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
原文节选
第二十七条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_979ba8366144_27 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_979ba8366144_27 (x : Request) :
    basis check_979ba8366144_27 x = .allowed ↔ established check_979ba8366144_27 x :=
  basis_iff check_979ba8366144_27 x
example : tests check_979ba8366144_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第三十七条（节选）　上级精神文明建设指导委员会工作机构可以对下级精神文明建设指导委员会工作机构文明行为促进工作进行考核。
主体许可行为
-/
def check_da58e444018b_37 : Rule := ⟨.may, none, some "上级精神文明建设指导委员会工作机构", "对下级精神文明建设指导委员会工作机构文明行为促进工作进行考核"⟩
theorem rule_da58e444018b_37 (x : Request) :
    basis check_da58e444018b_37 x = .allowed ↔ established check_da58e444018b_37 x :=
  basis_iff check_da58e444018b_37 x
example : tests check_da58e444018b_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第三十九条（节选）　国家机关、基层自治组织、公共场所管理单位可以招募志愿者或者聘请文明引导员协助做好文明行为促进工作。
主体许可行为
-/
def check_da58e444018b_39 : Rule := ⟨.may, none, some "国家机关、基层自治组织、公共场所管理单位", "招募志愿者或者聘请文明引导员协助做好文明行为促进工作"⟩
theorem rule_da58e444018b_39 (x : Request) :
    basis check_da58e444018b_39 x = .allowed ↔ established check_da58e444018b_39 x :=
  basis_iff check_da58e444018b_39 x
example : tests check_da58e444018b_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
