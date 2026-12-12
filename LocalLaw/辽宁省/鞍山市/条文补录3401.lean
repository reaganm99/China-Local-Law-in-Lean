import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第四十二条（节选）　供热行政主管部门和其他有关部门及其工作人员违反本条例规定，有下列行为之一的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）擅自变更经批准的供热专项规划的；（二）未依法审批供热工程项目和供热经营许可证的；（三）未依法审批供热单位停业、歇业的；（四）贪污、挪用供热建设资金、供热救助资金的；（五）未依法履行对供热单位的监督检查职责的；（六）接到供用热举报和投诉拒不受理或者不及时处理，以及发现违法行为拒不查处的；（七）出现供热突发事件，未及时采取应急措施，造成严重后果的；（八）其他滥用职权、玩忽职守、徇私舞弊行为的。
列举行为行政处分核对
-/
def check_320040013689_42 : Rule := ⟨"供热行政主管部门和其他有关部门及其工作人员违反本条例规定，", "由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员，依法给予行政处分", some "其所在单位或者上级主管部门", some "直接负责的主管人员和其他直接责任人员", .administrative,
    "擅自变更经批准的供热专项规划的", ["未依法审批供热工程项目和供热经营许可证的", "未依法审批供热单位停业、歇业的", "贪污、挪用供热建设资金、供热救助资金的", "未依法履行对供热单位的监督检查职责的", "接到供用热举报和投诉拒不受理或者不及时处理，以及发现违法行为拒不查处的", "出现供热突发事件，未及时采取应急措施，造成严重后果的", "其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_320040013689_42 (e : Evidence) :
    review check_320040013689_42 e = .matched ↔ supported check_320040013689_42 e :=
  matched_iff check_320040013689_42 e
example : tests check_320040013689_42 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第三十五条（节选）　实施工业遗产保护工作的相关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行或者怠于履行管理职责的；（二）发现违法行为不予查处，造成严重后果的；（三）擅自借用或者非法侵占国有工业遗产的；（四）贪污、挪用工业遗产保护经费的；（五）因不负责任造成工业遗产损毁或者流失的；（六）其他破坏工业遗产的行为。
列举行为处分核对
-/
def check_217b2e9e0490_35 : Rule := ⟨"实施工业遗产保护工作的相关部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员依法给予处分", none, some "直接负责的主管人员和其他直接责任人员", .discipline,
    "不履行或者怠于履行管理职责的", ["发现违法行为不予查处，造成严重后果的", "擅自借用或者非法侵占国有工业遗产的", "贪污、挪用工业遗产保护经费的", "因不负责任造成工业遗产损毁或者流失的", "其他破坏工业遗产的行为"]⟩
theorem rule_217b2e9e0490_35 (e : Evidence) :
    review check_217b2e9e0490_35 e = .matched ↔ supported check_217b2e9e0490_35 e :=
  matched_iff check_217b2e9e0490_35 e
example : tests check_217b2e9e0490_35 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《鞍山市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd
原文节选
第二十八条（节选）　水行政主管部门和其他有关部门，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）未依法作出行政许可决定的；（二）未按规定进行水土流失治理，造成严重后果的；（三）截留、挤占、挪用水土保持补偿费的；（四）未依法及时处理举报、投诉的；（五）违法行为不予及时查处或者查处不力，造成严重后果的；（六）其他玩忽职守、徇私舞弊、滥用职权的行为。
列举行为行政处分核对
-/
def check_bb56fd22be1f_28 : Rule := ⟨"水行政主管部门和其他有关部门，", "对直接负责的主管人员和其他直接责任人员，依法给予行政处分", none, some "直接负责的主管人员和其他直接责任人员", .administrative,
    "未依法作出行政许可决定的", ["未按规定进行水土流失治理，造成严重后果的", "截留、挤占、挪用水土保持补偿费的", "未依法及时处理举报、投诉的", "违法行为不予及时查处或者查处不力，造成严重后果的", "其他玩忽职守、徇私舞弊、滥用职权的行为"]⟩
theorem rule_bb56fd22be1f_28 (e : Evidence) :
    review check_bb56fd22be1f_28 e = .matched ↔ supported check_bb56fd22be1f_28 e :=
  matched_iff check_bb56fd22be1f_28 e
example : tests check_bb56fd22be1f_28 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二十九条（节选）　矿产资源行政主管部门及其他相关部门工作人员有下列行为之一的，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违法颁发采矿许可证的；（二）对违法行为不依法予以制止、处罚的；（三）以投资、入股等方式从事或者参与矿产资源的勘查、开采经营活动的；（四）其他徇私舞弊、滥用职权或者玩忽职守的行为。
列举行为行政处分核对
-/
def check_4e0bb8463de4_29 : Rule := ⟨"矿产资源行政主管部门及其他相关部门工作人员", "依法给予行政处分", none, none, .administrative,
    "违法颁发采矿许可证的", ["对违法行为不依法予以制止、处罚的", "以投资、入股等方式从事或者参与矿产资源的勘查、开采经营活动的", "其他徇私舞弊、滥用职权或者玩忽职守的行为"]⟩
theorem rule_4e0bb8463de4_29 (e : Evidence) :
    review check_4e0bb8463de4_29 e = .matched ↔ supported check_4e0bb8463de4_29 e :=
  matched_iff check_4e0bb8463de4_29 e
example : tests check_4e0bb8463de4_29 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
