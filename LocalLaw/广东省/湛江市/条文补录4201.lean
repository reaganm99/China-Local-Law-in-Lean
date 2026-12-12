import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第五十二条（节选）　市容环境卫生主管部门、其他有关职能部门和有关机构及其工作人员，有下列情形之一的，由所在单位或者上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）包庇、纵容违法行为人，对依法应当予以制止或者处罚的违法行为不予制止、处罚的；（二）对依法应当处理的举报、投诉不及时处理的；（三）对应当移送有关部门处理的案件不及时移送的；（四）不按照法律、法规相关规定实施行政许可、监督检查、行政处罚、行政强制的；（五）法律、法规规定的其他违法行为。
列举情形择一核对
-/
def check_da9342de2aa1_52 : Rule := ⟨"市容环境卫生主管部门、其他有关职能部门和有关机构及其工作人员，有", "下列情形之一的，由所在单位或者上级主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "包庇、纵容违法行为人，对依法应当予以制止或者处罚的违法行为不予制止、处罚的", "对依法应当处理的举报、投诉不及时处理的", ["对应当移送有关部门处理的案件不及时移送的", "不按照法律、法规相关规定实施行政许可、监督检查、行政处罚、行政强制的", "法律、法规规定的其他违法行为"], some "法律、法规规定的其他违法行为"⟩
theorem rule_da9342de2aa1_52 (e : Evidence) :
    review check_da9342de2aa1_52 e = .triggered ↔ hit check_da9342de2aa1_52 e :=
  hit_iff check_da9342de2aa1_52 e
example : tests check_da9342de2aa1_52 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第二十条（节选）　国家机关及其工作人员在文明行为促进工作中有下列行为之一的，由相关单位依法责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）不履行或者怠于履行监督管理职责的；（二）未建立不文明行为投诉、举报、查处制度或者接到投诉、举报后不及时处理的；（三）其他不履行或者不正确履行职责的行为。
列举行为择一核对
-/
def check_ac42e859a8df_20 : Rule := ⟨"国家机关及其工作人员在文明行为促进工作中有", "下列行为之一的，由相关单位依法责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分",
    "不履行或者怠于履行监督管理职责的", "未建立不文明行为投诉、举报、查处制度或者接到投诉、举报后不及时处理的", ["其他不履行或者不正确履行职责的行为"], some "其他不履行或者不正确履行职责的行为"⟩
theorem rule_ac42e859a8df_20 (e : Evidence) :
    review check_ac42e859a8df_20 e = .triggered ↔ hit check_ac42e859a8df_20 e :=
  hit_iff check_ac42e859a8df_20 e
example : tests check_ac42e859a8df_20 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
