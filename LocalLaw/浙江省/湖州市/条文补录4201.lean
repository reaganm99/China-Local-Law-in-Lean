import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第三十七条（节选）　客运出租汽车经营者有下列情形之一的，由交通运输主管部门责令限期改正；逾期不改正的，由交通运输主管部门吊销其相应的许可证：（一）擅自停运，损害社会公共利益的；（二）服务质量考核不合格的。
列举情形择一核对
-/
def check_7a0e1e066337_37 : Rule := ⟨"客运出租汽车经营者有", "下列情形之一的，由交通运输主管部门责令限期改正；逾期不改正的，由交通运输主管部门吊销其相应的许可证",
    "擅自停运，损害社会公共利益的", "服务质量考核不合格的", [], none⟩
theorem rule_7a0e1e066337_37 (e : Evidence) :
    review check_7a0e1e066337_37 e = .triggered ↔ hit check_7a0e1e066337_37 e :=
  hit_iff check_7a0e1e066337_37 e
example : tests check_7a0e1e066337_37 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第三十条（节选）　违反本条例规定，负有电梯使用安全监督管理职责的部门及其工作人员有下列情形之一的，由有权机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分：（一）未依法对电梯使用安全工作开展监督检查的；（二）发现在用电梯存在严重事故隐患未依法进行处理的；（三）发现违法行为未依法进行查处的；（四）在应急救援工作中失职的；（五）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举情形择一核对
-/
def check_f53673ae11d6_30 : Rule := ⟨"违反本条例规定，负有电梯使用安全监督管理职责的部门及其工作人员有", "下列情形之一的，由有权机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分",
    "未依法对电梯使用安全工作开展监督检查的", "发现在用电梯存在严重事故隐患未依法进行处理的", ["发现违法行为未依法进行查处的", "在应急救援工作中失职的", "其他滥用职权、玩忽职守、徇私舞弊的行为"], some "其他滥用职权、玩忽职守、徇私舞弊的行为"⟩
theorem rule_f53673ae11d6_30 (e : Evidence) :
    review check_f53673ae11d6_30 e = .triggered ↔ hit check_f53673ae11d6_30 e :=
  hit_iff check_f53673ae11d6_30 e
example : tests check_f53673ae11d6_30 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第四十条（节选）　调解员在调解工作中有下列行为之一的，由其主管部门或者所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘；造成严重后果的，依法追究法律责任：（一）偏袒一方当事人的；（二）侮辱、恐吓当事人的；（三）收受、索取当事人财物或者牟取其他不正当利益的；（四）泄露国家秘密、商业秘密、当事人个人隐私的；（五）属于调解范围，无正当理由拒不调解的；（六）其他违反职业道德的行为。
列举行为择一核对
-/
def check_eaa655a05615_40 : Rule := ⟨"调解员在调解工作中有", "下列行为之一的，由其主管部门或者所在的调解组织给予批评教育、责令改正；情节严重的，由推选或者聘任单位予以罢免或者解聘；造成严重后果的，依法追究法律责任",
    "偏袒一方当事人的", "侮辱、恐吓当事人的", ["收受、索取当事人财物或者牟取其他不正当利益的", "泄露国家秘密、商业秘密、当事人个人隐私的", "属于调解范围，无正当理由拒不调解的", "其他违反职业道德的行为"], some "其他违反职业道德的行为"⟩
theorem rule_eaa655a05615_40 (e : Evidence) :
    review check_eaa655a05615_40 e = .triggered ↔ hit check_eaa655a05615_40 e :=
  hit_iff check_eaa655a05615_40 e
example : tests check_eaa655a05615_40 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第四十三条（节选）　各级人民政府及有关部门、群团组织、基层群众性自治组织违反本条例规定，有下列情形之一的，由有权机关责令限期改正；拒不改正或者造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分或者其他处理：（一）未建立预防和化解矛盾纠纷工作责任制的；（二）负有化解矛盾纠纷工作职责，无正当理由，拒不受理的；（三）未履行或者未正确履行预防和化解矛盾纠纷工作职责，导致矛盾纠纷激化的。
列举情形择一核对
-/
def check_eaa655a05615_43 : Rule := ⟨"各级人民政府及有关部门、群团组织、基层群众性自治组织违反本条例规定，有", "下列情形之一的，由有权机关责令限期改正；拒不改正或者造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分或者其他处理",
    "未建立预防和化解矛盾纠纷工作责任制的", "负有化解矛盾纠纷工作职责，无正当理由，拒不受理的", ["未履行或者未正确履行预防和化解矛盾纠纷工作职责，导致矛盾纠纷激化的"], none⟩
theorem rule_eaa655a05615_43 (e : Evidence) :
    review check_eaa655a05615_43 e = .triggered ↔ hit check_eaa655a05615_43 e :=
  hit_iff check_eaa655a05615_43 e
example : tests check_eaa655a05615_43 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
