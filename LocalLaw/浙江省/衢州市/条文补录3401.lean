import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十九条（节选）　农村住房建设管理工作相关的政府、部门、单位、村级组织及工作人员，有下列情形之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未组织编制或者未按照法定程序编制、审批、修改村庄规划的；（二）未按照规定办理宅基地用地审批和乡村建设规划许可手续的;（三）未按照规定进行用地、规划核实的;（四）未履行农村住房建设巡查职责导致违法建设发生的；（五）有其他玩忽职守、滥用职权或者徇私舞弊行为的。
列举行为处分核对
-/
def check_b7005fb61a04_39 : Rule := ⟨"农村住房建设管理工作相关的政府、部门、单位、村级组织及工作人员，", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "未组织编制或者未按照法定程序编制、审批、修改村庄规划的", ["未按照规定办理宅基地用地审批和乡村建设规划许可手续的", "未按照规定进行用地、规划核实的", "未履行农村住房建设巡查职责导致违法建设发生的", "有其他玩忽职守、滥用职权或者徇私舞弊行为的"]⟩
theorem rule_b7005fb61a04_39 (e : Evidence) :
    review check_b7005fb61a04_39 e = .matched ↔ supported check_b7005fb61a04_39 e :=
  matched_iff check_b7005fb61a04_39 e
example : tests check_b7005fb61a04_39 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第二十四条（节选）　城乡网格化服务管理工作相关的政府、部门、单位及工作人员，有玩忽职守、滥用职权、徇私舞弊、弄虚作假的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_5846782de0c8_24 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "城乡网格化服务管理工作相关的政府、部门、单位及工作人员，有玩忽职守、滥用职权、徇私舞弊、弄虚作假的", []⟩
theorem rule_5846782de0c8_24 (e : Evidence) :
    review check_5846782de0c8_24 e = .matched ↔ supported check_5846782de0c8_24 e :=
  matched_iff check_5846782de0c8_24 e
example : tests check_5846782de0c8_24 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第四十九条（节选）　在文明行为促进工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_96feec3a0e45_49 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在文明行为促进工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_96feec3a0e45_49 (e : Evidence) :
    review check_96feec3a0e45_49 e = .matched ↔ supported check_96feec3a0e45_49 e :=
  matched_iff check_96feec3a0e45_49 e
example : tests check_96feec3a0e45_49 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第五十七条（节选）　在物业管理工作中负有管理职责的政府、部门、单位及其工作人员玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_40bd46e35bce_57 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在物业管理工作中负有管理职责的政府、部门、单位及其工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_40bd46e35bce_57 (e : Evidence) :
    review check_40bd46e35bce_57 e = .matched ↔ supported check_40bd46e35bce_57 e :=
  matched_iff check_40bd46e35bce_57 e
example : tests check_40bd46e35bce_57 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第二十六条（节选）　在电梯安全管理工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_3bfcc3faa787_26 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在电梯安全管理工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_3bfcc3faa787_26 (e : Evidence) :
    review check_3bfcc3faa787_26 e = .matched ↔ supported check_3bfcc3faa787_26 e :=
  matched_iff check_3bfcc3faa787_26 e
example : tests check_3bfcc3faa787_26 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第三十四条（节选）　各级人民政府、有关部门、单位及其工作人员在碳账户建设和应用工作中未按照本条例规定履行职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4d16a80d1738_34 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "各级人民政府、有关部门、单位及其工作人员在碳账户建设和应用工作中未按照本条例规定履行职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的", []⟩
theorem rule_4d16a80d1738_34 (e : Evidence) :
    review check_4d16a80d1738_34 e = .matched ↔ supported check_4d16a80d1738_34 e :=
  matched_iff check_4d16a80d1738_34 e
example : tests check_4d16a80d1738_34 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《衢州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab447b556f
原文节选
第二十条（节选）　在餐厨垃圾管理工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
履职行为处分核对
-/
def check_63cf93276334_20 : Rule := ⟨"", "由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", some "有权机关", some "直接负责的主管人员和其他直接责任人员", .discipline,
    "在餐厨垃圾管理工作中负有管理职责的政府、部门、单位及其工作人员有玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_63cf93276334_20 (e : Evidence) :
    review check_63cf93276334_20 e = .matched ↔ supported check_63cf93276334_20 e :=
  matched_iff check_63cf93276334_20 e
example : tests check_63cf93276334_20 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
