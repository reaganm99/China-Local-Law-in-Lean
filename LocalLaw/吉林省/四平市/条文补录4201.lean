import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第三十六条（节选）　常务委员会制定的地方性法规，有下列情形之一的，由常务委员会负责解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
列举情形择一核对
-/
def check_3315e9bdf69c_36 : Rule := ⟨"常务委员会制定的地方性法规，有", "下列情形之一的，由常务委员会负责解释",
    "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", [], none⟩
theorem rule_3315e9bdf69c_36 (e : Evidence) :
    review check_3315e9bdf69c_36 e = .triggered ↔ hit check_3315e9bdf69c_36 e :=
  hit_iff check_3315e9bdf69c_36 e
example : tests check_3315e9bdf69c_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
原文节选
第十条（节选）　工程项目符合下列情形之一的，可以不进行海绵城市建设：（一）投资额在三十万元以下或者建筑面积在三百平方米以下的建筑工程；（二）文物保护、抢险救灾、临时性建筑、军用房屋建筑等特殊工程；（三）已正式交付使用的建筑小区、学校、医院、办公场所等区域配建养老、健身、停车、变配电室、水气热力加压站、食堂等配套公共建筑；（四）不涉及室外建设的旧建筑物的翻新、改造、加固、加层等工程。
列举情形择一核对
-/
def check_15444477d86f_10 : Rule := ⟨"工程项目符合", "下列情形之一的，可以不进行海绵城市建设",
    "投资额在三十万元以下或者建筑面积在三百平方米以下的建筑工程", "文物保护、抢险救灾、临时性建筑、军用房屋建筑等特殊工程", ["已正式交付使用的建筑小区、学校、医院、办公场所等区域配建养老、健身、停车、变配电室、水气热力加压站、食堂等配套公共建筑", "不涉及室外建设的旧建筑物的翻新、改造、加固、加层等工程"], none⟩
theorem rule_15444477d86f_10 (e : Evidence) :
    review check_15444477d86f_10 e = .triggered ↔ hit check_15444477d86f_10 e :=
  hit_iff check_15444477d86f_10 e
example : tests check_15444477d86f_10 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第十七条（节选）　承担矛盾纠纷化解职能的单位有下列情形之一的，由有权处理的主管机关责令单位限期改正，逾期不改正的，予以通报、约谈、督办；拒不改正或者造成严重后果的，由相关机关对主管人员和其他直接责任人员依法追究责任：（一）未建立或者未落实矛盾纠纷化解工作机制的；（二）无正当理由拒不受理矛盾纠纷化解申请的；（三）未及时采取有效措施化解矛盾纠纷，造成严重后果的；（四）对职责范围内无法化解的矛盾纠纷迟报、漏报、瞒报的；（五）法律法规规定的其他行为。
列举情形择一核对
-/
def check_61c55e089472_17 : Rule := ⟨"承担矛盾纠纷化解职能的单位有", "下列情形之一的，由有权处理的主管机关责令单位限期改正，逾期不改正的，予以通报、约谈、督办；拒不改正或者造成严重后果的，由相关机关对主管人员和其他直接责任人员依法追究责任",
    "未建立或者未落实矛盾纠纷化解工作机制的", "无正当理由拒不受理矛盾纠纷化解申请的", ["未及时采取有效措施化解矛盾纠纷，造成严重后果的", "对职责范围内无法化解的矛盾纠纷迟报、漏报、瞒报的", "法律法规规定的其他行为"], some "法律法规规定的其他行为"⟩
theorem rule_61c55e089472_17 (e : Evidence) :
    review check_61c55e089472_17 e = .triggered ↔ hit check_61c55e089472_17 e :=
  hit_iff check_61c55e089472_17 e
example : tests check_61c55e089472_17 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
