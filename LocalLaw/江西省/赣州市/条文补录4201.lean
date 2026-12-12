import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三十五条（节选）　违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员,依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反法定权限、程序，擅自批准或者修改村庄规划的；（二）违反法定权限、程序或者不按照村庄规划确定的用途批准用地的；（三）超越职权或者对不符合法定条件的申请人核发乡村建设规划许可证、宅基地批准书的；（四）发现未经批准或者违反批准规定进行建设的行为不予查处，或者接到举报后不依法处理的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举情形择一核对
-/
def check_714b3f54f059_35 : Rule := ⟨"违反本条例规定，有", "下列情形之一的，对直接负责的主管人员和其他直接责任人员,依法给予处分；构成犯罪的，依法追究刑事责任",
    "违反法定权限、程序，擅自批准或者修改村庄规划的", "违反法定权限、程序或者不按照村庄规划确定的用途批准用地的", ["超越职权或者对不符合法定条件的申请人核发乡村建设规划许可证、宅基地批准书的", "发现未经批准或者违反批准规定进行建设的行为不予查处，或者接到举报后不依法处理的", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_714b3f54f059_35 (e : Evidence) :
    review check_714b3f54f059_35 e = .triggered ↔ hit check_714b3f54f059_35 e :=
  hit_iff check_714b3f54f059_35 e
example : tests check_714b3f54f059_35 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第三十六条（节选）　违反本条例规定，有下列行为之一的，由市、县（市、区）人民政府燃气主管部门责令燃气经营者限期改正；逾期不改正的，处每瓶一百元罚款：（一）自有气瓶没有清晰的燃气经营者名称标识或者警示标签的；（二）充装后的气瓶角阀未密封，或者未粘贴合格标签的。
列举行为择一核对
-/
def check_0193af348d4b_36 : Rule := ⟨"违反本条例规定，有", "下列行为之一的，由市、县（市、区）人民政府燃气主管部门责令燃气经营者限期改正；逾期不改正的，处每瓶一百元罚款",
    "自有气瓶没有清晰的燃气经营者名称标识或者警示标签的", "充装后的气瓶角阀未密封，或者未粘贴合格标签的", [], none⟩
theorem rule_0193af348d4b_36 (e : Evidence) :
    review check_0193af348d4b_36 e = .triggered ↔ hit check_0193af348d4b_36 e :=
  hit_iff check_0193af348d4b_36 e
example : tests check_0193af348d4b_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
