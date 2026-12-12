import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第三十条（节选）　在农村房屋建设管理过程中有下列情形之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）违反本条例第二十四条规定，不组织巡查，情节严重的，或者巡查发现违反乡（镇）国土空间规划、村庄规划的建设行为和建设工程，不及时报告、制止和查处的；（二）未按照法律、法规的规定发放乡村建设规划许可证和用地批准书的；（三）发生占用永久基本农田等违法用地案件造成严重后果的；（四）有其他玩忽职守、滥用职权、徇私舞弊等行为。
列举情形择一核对
-/
def check_62e80ebdc2cd_30 : Rule := ⟨"在农村房屋建设管理过程中有", "下列情形之一的，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任",
    "违反本条例第二十四条规定，不组织巡查，情节严重的，或者巡查发现违反乡（镇）国土空间规划、村庄规划的建设行为和建设工程，不及时报告、制止和查处的", "未按照法律、法规的规定发放乡村建设规划许可证和用地批准书的", ["发生占用永久基本农田等违法用地案件造成严重后果的", "有其他玩忽职守、滥用职权、徇私舞弊等行为"], some "有其他玩忽职守、滥用职权、徇私舞弊等行为"⟩
theorem rule_62e80ebdc2cd_30 (e : Evidence) :
    review check_62e80ebdc2cd_30 e = .triggered ↔ hit check_62e80ebdc2cd_30 e :=
  hit_iff check_62e80ebdc2cd_30 e
example : tests check_62e80ebdc2cd_30 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第三十六条（节选）　有下列情形之一的，按照管理权限，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定设置地理界标、警示标志、隔离防护设施；（二）未履行水体巡查、水质监测等职责，或者伪造、篡改监测数据；（三）未依法处置水体污染事故；（四）违法批准建设项目、准予经营行为；（五）未对违法行为依法实施查处；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举情形择一核对
-/
def check_44f06a5d86ea_36 : Rule := ⟨"有", "下列情形之一的，按照管理权限，由有关机关依法给予处分；构成犯罪的，依法追究刑事责任",
    "未按照规定设置地理界标、警示标志、隔离防护设施", "未履行水体巡查、水质监测等职责，或者伪造、篡改监测数据", ["未依法处置水体污染事故", "违法批准建设项目、准予经营行为", "未对违法行为依法实施查处", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_44f06a5d86ea_36 (e : Evidence) :
    review check_44f06a5d86ea_36 e = .triggered ↔ hit check_44f06a5d86ea_36 e :=
  hit_iff check_44f06a5d86ea_36 e
example : tests check_44f06a5d86ea_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
