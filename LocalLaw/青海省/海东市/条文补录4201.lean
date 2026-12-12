import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第三十五条（节选）　乡村旅游经营者违反本条例规定，有下列行为之一的，由有关部门依法处理；构成犯罪的，依法追究刑事责任：（一）未依法公开服务项目和收费标准，存在价格违法行为的；（二）进行虚假宣传，欺客宰客或者强制消费的；（三）食品生产经营不符合食品安全规定的；（四）法律、法规规定的其他行为。
列举行为择一核对
-/
def check_63da0db82e1a_35 : Rule := ⟨"乡村旅游经营者违反本条例规定，有", "下列行为之一的，由有关部门依法处理；构成犯罪的，依法追究刑事责任",
    "未依法公开服务项目和收费标准，存在价格违法行为的", "进行虚假宣传，欺客宰客或者强制消费的", ["食品生产经营不符合食品安全规定的", "法律、法规规定的其他行为"], some "法律、法规规定的其他行为"⟩
theorem rule_63da0db82e1a_35 (e : Evidence) :
    review check_63da0db82e1a_35 e = .triggered ↔ hit check_63da0db82e1a_35 e :=
  hit_iff check_63da0db82e1a_35 e
example : tests check_63da0db82e1a_35 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五十六条（节选）　违反本条例规定，有下列情形之一的，依法承担停止侵害、消除影响、恢复名誉、赔礼道歉、赔偿损失等民事法律责任；构成犯罪的，依法追究刑事责任：（一）危及河湟文化物质资源安全和破坏物质资源历史风貌的；（二）擅自改变传统工艺的生产方式、工艺流程和核心技艺的；（三）在商业活动中损害河湟文化的形象、声誉的；（四）损毁列入保护名录的河湟文化实物的。
列举情形择一核对
-/
def check_1d37096abfea_56 : Rule := ⟨"违反本条例规定，有", "下列情形之一的，依法承担停止侵害、消除影响、恢复名誉、赔礼道歉、赔偿损失等民事法律责任；构成犯罪的，依法追究刑事责任",
    "危及河湟文化物质资源安全和破坏物质资源历史风貌的", "擅自改变传统工艺的生产方式、工艺流程和核心技艺的", ["在商业活动中损害河湟文化的形象、声誉的", "损毁列入保护名录的河湟文化实物的"], none⟩
theorem rule_1d37096abfea_56 (e : Evidence) :
    review check_1d37096abfea_56 e = .triggered ↔ hit check_1d37096abfea_56 e :=
  hit_iff check_1d37096abfea_56 e
example : tests check_1d37096abfea_56 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十八条（节选）　行政机关及其工作人员有下列行为之一的，由监察机关或者行政机关依法对直接负责的主管人员和其他责任人员给予处分；构成犯罪的，依法追究法律责任：（一）未按本条例规定履行规划、建设与保护职责的；（二）未依法实施监督管理的；（三）未完成绿色宜居城市考核目标的；（四）未依法及时受理检举、投诉和控告或者不及时进行调查处理的；（五）其他玩忽职守、滥用职权、徇私舞弊的。
列举行为择一核对
-/
def check_bb8826a2bb84_48 : Rule := ⟨"行政机关及其工作人员有", "下列行为之一的，由监察机关或者行政机关依法对直接负责的主管人员和其他责任人员给予处分；构成犯罪的，依法追究法律责任",
    "未按本条例规定履行规划、建设与保护职责的", "未依法实施监督管理的", ["未完成绿色宜居城市考核目标的", "未依法及时受理检举、投诉和控告或者不及时进行调查处理的", "其他玩忽职守、滥用职权、徇私舞弊的"], some "其他玩忽职守、滥用职权、徇私舞弊的"⟩
theorem rule_bb8826a2bb84_48 (e : Evidence) :
    review check_bb8826a2bb84_48 e = .triggered ↔ hit check_bb8826a2bb84_48 e :=
  hit_iff check_bb8826a2bb84_48 e
example : tests check_bb8826a2bb84_48 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
