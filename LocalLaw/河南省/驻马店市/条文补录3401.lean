import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《驻马店市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c
原文节选
第十七条（节选）　各级人民政府及有关部门违反本条例规定，未履行农村生活垃圾治理职责的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_31768060d934_17 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府及有关部门违反本条例规定，未履行农村生活垃圾治理职责的", []⟩
theorem rule_31768060d934_17 (e : Evidence) :
    review check_31768060d934_17 e = .matched ↔ supported check_31768060d934_17 e :=
  matched_iff check_31768060d934_17 e
example : tests check_31768060d934_17 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第四十三条（节选）　城市绿化主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）擅自改变绿地系统规划、绿线和绿地性质、用途的；（二）擅自降低绿地率标准批准建设项目的；（三）擅自更换行道树种的；（四）未经核实或者经核实不符合规划条件和许可内容，擅自出具建设工程规划核实合格手续、办理竣工备案手续、房屋产权登记手续的；（五）其他徇私舞弊、滥用职权、玩忽职守的行为。
列举行为行政处分核对
-/
def check_7b62e7946981_43 : Rule := ⟨"城市绿化主管部门和其他有关部门及其工作人员违反本条例规定，", "依法给予行政处分", none, none, .administrative,
    "擅自改变绿地系统规划、绿线和绿地性质、用途的", ["擅自降低绿地率标准批准建设项目的", "擅自更换行道树种的", "未经核实或者经核实不符合规划条件和许可内容，擅自出具建设工程规划核实合格手续、办理竣工备案手续、房屋产权登记手续的", "其他徇私舞弊、滥用职权、玩忽职守的行为"]⟩
theorem rule_7b62e7946981_43 (e : Evidence) :
    review check_7b62e7946981_43 e = .matched ↔ supported check_7b62e7946981_43 e :=
  matched_iff check_7b62e7946981_43 e
example : tests check_7b62e7946981_43 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
