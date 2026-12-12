import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第二十一条（节选）　市、县（市、区）科技服务行政主管部门和其他有关部门的工作人员滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分；
履职行为行政处分核对
-/
def check_c37173d4ef99_21 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "市、县（市、区）科技服务行政主管部门和其他有关部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_c37173d4ef99_21 (e : Evidence) :
    review check_c37173d4ef99_21 e = .matched ↔ supported check_c37173d4ef99_21 e :=
  matched_iff check_c37173d4ef99_21 e
example : tests check_c37173d4ef99_21 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第二十二条（节选）　农业资源管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或上级主管机关依法给予行政处分；
履职行为行政处分核对
-/
def check_6b77e4da44fc_22 : Rule := ⟨"", "由其所在单位或上级主管机关依法给予行政处分", some "其所在单位或上级主管机关", none, .administrative,
    "农业资源管理部门的工作人员滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_6b77e4da44fc_22 (e : Evidence) :
    review check_6b77e4da44fc_22 e = .matched ↔ supported check_6b77e4da44fc_22 e :=
  matched_iff check_6b77e4da44fc_22 e
example : tests check_6b77e4da44fc_22 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其森林防火指挥机构、林业主管部门或者其他有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依据有关规定给予处分；构成犯罪的，依法追究刑事责任：（一）发现森林火灾隐患未及时下达森林火灾隐患整改通知书的；（二）瞒报、谎报或者故意拖延报告森林火灾的；（三）未及时采取森林火灾扑救措施的；（四）不依法履行职责的其他行为。
列举行为处分核对
-/
def check_79e935a19015_39 : Rule := ⟨"市、县（市、区）人民政府及其森林防火指挥机构、林业主管部门或者其他有关部门及其工作人员，", "对直接负责的主管人员和其他直接责任人员依据有关规定给予处分", none, some "直接负责的主管人员和其他直接责任人员依据有关规定", .discipline,
    "发现森林火灾隐患未及时下达森林火灾隐患整改通知书的", ["瞒报、谎报或者故意拖延报告森林火灾的", "未及时采取森林火灾扑救措施的", "不依法履行职责的其他行为"]⟩
theorem rule_79e935a19015_39 (e : Evidence) :
    review check_79e935a19015_39 e = .matched ↔ supported check_79e935a19015_39 e :=
  matched_iff check_79e935a19015_39 e
example : tests check_79e935a19015_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
原文节选
第三十三条（节选）　违反本条例规定，政府有关部门及其工作人员未履行终身教育职责的，由监察机关依法给予行政处分。
履职行为行政处分核对
-/
def check_13ee6d05dd8e_33 : Rule := ⟨"", "由监察机关依法给予行政处分", some "监察机关", none, .administrative,
    "违反本条例规定，政府有关部门及其工作人员未履行终身教育职责的", []⟩
theorem rule_13ee6d05dd8e_33 (e : Evidence) :
    review check_13ee6d05dd8e_33 e = .matched ↔ supported check_13ee6d05dd8e_33 e :=
  matched_iff check_13ee6d05dd8e_33 e
example : tests check_13ee6d05dd8e_33 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
