import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第五十一条（节选）　旅游主管部门或者其他有关部门及其工作人员有下列情形之一，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）不执行或者擅自变更旅游发展规划、旅游专项规划的；（二）未按照规定制定、启动旅游突发事件应急预案的；（三）未按照规定时限受理和处理旅游投诉的；（四）不履行监督检查职责或者发现违法行为不予查处的；（五）接受旅游经营者财物的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举情形择一核对
-/
def check_b96a6069c042_51 : Rule := ⟨"旅游主管部门或者其他有关部门及其工作人员有", "下列情形之一，对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任",
    "不执行或者擅自变更旅游发展规划、旅游专项规划的", "未按照规定制定、启动旅游突发事件应急预案的", ["未按照规定时限受理和处理旅游投诉的", "不履行监督检查职责或者发现违法行为不予查处的", "接受旅游经营者财物的", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_b96a6069c042_51 (e : Evidence) :
    review check_b96a6069c042_51 e = .triggered ↔ hit check_b96a6069c042_51 e :=
  hit_iff check_b96a6069c042_51 e
example : tests check_b96a6069c042_51 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三十七条（节选）　承担河道管理职责的行政机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）对不符合法定条件的单位和个人实施行政许可、签署同意意见的；（二）不按照规定收取规费，或者截留、挤占、挪用规费的；（三）不依法履行监督职责，发现违法行为不依法予以查处，造成严重后果的；（四）玩忽职守、滥用职权、徇私舞弊的其他行为。
列举行为择一核对
-/
def check_dbd6dfd775c8_37 : Rule := ⟨"承担河道管理职责的行政机关及其工作人员有", "下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任",
    "对不符合法定条件的单位和个人实施行政许可、签署同意意见的", "不按照规定收取规费，或者截留、挤占、挪用规费的", ["不依法履行监督职责，发现违法行为不依法予以查处，造成严重后果的", "玩忽职守、滥用职权、徇私舞弊的其他行为"], none⟩
theorem rule_dbd6dfd775c8_37 (e : Evidence) :
    review check_dbd6dfd775c8_37 e = .triggered ↔ hit check_dbd6dfd775c8_37 e :=
  hit_iff check_dbd6dfd775c8_37 e
example : tests check_dbd6dfd775c8_37 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
