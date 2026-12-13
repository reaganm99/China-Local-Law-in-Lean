import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第四十五条（节选）　行政事业性收费单位违反本条例第二十一条规定的，由价格主管部门责令停止违法行为，
责令停止事项核对
-/
def check_6de1381e0511_45 : Rule :=
  ⟨"行政事业性收费单位违反本条例第二十一条规定的", "价格主管部门", "停止违法行为", .unspecified⟩
theorem rule_6de1381e0511_45 (e : Evidence) :
    review check_6de1381e0511_45 e = .matched ↔ confirmed check_6de1381e0511_45 e :=
  matched_iff check_6de1381e0511_45 e
example : tests check_6de1381e0511_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第四十三条（节选）　违反本条例规定，企业无正当理由拒绝与企业工会就工资分配、调整机制以及支付方式等事项进行集体协商的，由县级以上人民政府人力资源和社会保障部门责令改正，
责令改正事项核对
-/
def check_a5e0560f81e7_43 : Rule :=
  ⟨"违反本条例规定，企业无正当理由拒绝与企业工会就工资分配、调整机制以及支付方式等事项进行集体协商的", "县级以上人民政府人力资源和社会保障部门", "改正", .unspecified⟩
theorem rule_a5e0560f81e7_43 (e : Evidence) :
    review check_a5e0560f81e7_43 e = .matched ↔ confirmed check_a5e0560f81e7_43 e :=
  matched_iff check_a5e0560f81e7_43 e
example : tests check_a5e0560f81e7_43 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86cda3b30bb7
原文节选
第三十九条（节选）　违反本条例第二十九条第三款规定，有关部门和单位未提供信息资源和信息共享服务的，由县级以上人民政府信息化主管部门责令改正；
责令改正事项核对
-/
def check_fc111b2819ed_39 : Rule :=
  ⟨"违反本条例第二十九条第三款规定，有关部门和单位未提供信息资源和信息共享服务的", "县级以上人民政府信息化主管部门", "改正", .unspecified⟩
theorem rule_fc111b2819ed_39 (e : Evidence) :
    review check_fc111b2819ed_39 e = .matched ↔ confirmed check_fc111b2819ed_39 e :=
  matched_iff check_fc111b2819ed_39 e
example : tests check_fc111b2819ed_39 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第四十五条（节选）　违反本条例规定，公共体育设施未按照规定向公众开放、未实行免费或者优惠开放的，由县级以上人民政府体育主管部门责令改正；
责令改正事项核对
-/
def check_6b7b02789fb2_45 : Rule :=
  ⟨"违反本条例规定，公共体育设施未按照规定向公众开放、未实行免费或者优惠开放的", "县级以上人民政府体育主管部门", "改正", .unspecified⟩
theorem rule_6b7b02789fb2_45 (e : Evidence) :
    review check_6b7b02789fb2_45 e = .matched ↔ confirmed check_6b7b02789fb2_45 e :=
  matched_iff check_6b7b02789fb2_45 e
example : tests check_6b7b02789fb2_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第三十六条（节选）　违反本条例第八条第一款和第十九条第一项规定，在场外进行交易或者规避招标的，由综合监督管理机构责令限期改正，
责令限期改正事项核对
-/
def check_f89ec83c9176_36 : Rule :=
  ⟨"违反本条例第八条第一款和第十九条第一项规定，在场外进行交易或者规避招标的", "综合监督管理机构", "改正", .deadline⟩
theorem rule_f89ec83c9176_36 (e : Evidence) :
    review check_f89ec83c9176_36 e = .matched ↔ confirmed check_f89ec83c9176_36 e :=
  matched_iff check_f89ec83c9176_36 e
example : tests check_f89ec83c9176_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第四十九条（节选）　学校未依法履行安全管理职责的，由县级以上人民政府教育部门或者其他学校主管部门责令改正，
责令改正事项核对
-/
def check_baff3bd55a11_49 : Rule :=
  ⟨"学校未依法履行安全管理职责的", "县级以上人民政府教育部门或者其他学校主管部门", "改正", .unspecified⟩
theorem rule_baff3bd55a11_49 (e : Evidence) :
    review check_baff3bd55a11_49 e = .matched ↔ confirmed check_baff3bd55a11_49 e :=
  matched_iff check_baff3bd55a11_49 e
example : tests check_baff3bd55a11_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929eb253566568
原文节选
第三十四条（节选）　用人单位违反本条例第二十一条规定，无正当理由拒绝提供相关资料、提供虚假资料或者隐匿、毁灭资料的，由县级以上人民政府人力资源和社会保障部门责令限期改正，
责令限期改正事项核对
-/
def check_72726385ed4a_34 : Rule :=
  ⟨"用人单位违反本条例第二十一条规定，无正当理由拒绝提供相关资料、提供虚假资料或者隐匿、毁灭资料的", "县级以上人民政府人力资源和社会保障部门", "改正", .deadline⟩
theorem rule_72726385ed4a_34 (e : Evidence) :
    review check_72726385ed4a_34 e = .matched ↔ confirmed check_72726385ed4a_34 e :=
  matched_iff check_72726385ed4a_34 e
example : tests check_72726385ed4a_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第四十五条（节选）　违反本条例第三十五条第二款规定，以生活习惯为由拒绝录用散居少数民族公民的，由该企业、事业单位的主管部门责令其改正；
责令改正事项核对
-/
def check_862d13e5b518_45 : Rule :=
  ⟨"违反本条例第三十五条第二款规定，以生活习惯为由拒绝录用散居少数民族公民的", "该企业、事业单位的主管部门", "其改正", .unspecified⟩
theorem rule_862d13e5b518_45 (e : Evidence) :
    review check_862d13e5b518_45 e = .matched ↔ confirmed check_862d13e5b518_45 e :=
  matched_iff check_862d13e5b518_45 e
example : tests check_862d13e5b518_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第四十一条（节选）　司法行政部门、其他有关国家机关的工作人员在法律援助工作中，未按照本条例规定履行相应职责的，由其所在单位或者上级主管部门责令改正，
责令改正事项核对
-/
def check_09bf010a5a0e_41 : Rule :=
  ⟨"司法行政部门、其他有关国家机关的工作人员在法律援助工作中，未按照本条例规定履行相应职责的", "其所在单位或者上级主管部门", "改正", .unspecified⟩
theorem rule_09bf010a5a0e_41 (e : Evidence) :
    review check_09bf010a5a0e_41 e = .matched ↔ confirmed check_09bf010a5a0e_41 e :=
  matched_iff check_09bf010a5a0e_41 e
example : tests check_09bf010a5a0e_41 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第六十六条（节选）　违反本条例第三十七条第三款规定，未依法建立单位专职消防队或者其他消防组织的，由其上级主管部门责令限期改正；
责令限期改正事项核对
-/
def check_0292a1a33743_66 : Rule :=
  ⟨"违反本条例第三十七条第三款规定，未依法建立单位专职消防队或者其他消防组织的", "其上级主管部门", "改正", .deadline⟩
theorem rule_0292a1a33743_66 (e : Evidence) :
    review check_0292a1a33743_66 e = .matched ↔ confirmed check_0292a1a33743_66 e :=
  matched_iff check_0292a1a33743_66 e
example : tests check_0292a1a33743_66 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第三十八条（节选）　违反本条例第二十五条第二款规定的，由教育和其他有关部门按照职责分工责令限期改正，
责令限期改正事项核对
-/
def check_f8543bf344ec_38 : Rule :=
  ⟨"违反本条例第二十五条第二款规定的", "教育和其他有关部门按照职责分工", "改正", .deadline⟩
theorem rule_f8543bf344ec_38 (e : Evidence) :
    review check_f8543bf344ec_38 e = .matched ↔ confirmed check_f8543bf344ec_38 e :=
  matched_iff check_f8543bf344ec_38 e
example : tests check_f8543bf344ec_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第五十七条（节选）　违反本条例第二十七条第二款规定，船舶或者船舶水污染物接收、转运、处置单位未如实填报相关信息的，由船舶污染防治主管部门和生态环境、住房和城乡建设等部门按照职责分工责令改正，
责令改正事项核对
-/
def check_5dcb054b2bcb_57 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，船舶或者船舶水污染物接收、转运、处置单位未如实填报相关信息的", "船舶污染防治主管部门和生态环境、住房和城乡建设等部门按照职责分工", "改正", .unspecified⟩
theorem rule_5dcb054b2bcb_57 (e : Evidence) :
    review check_5dcb054b2bcb_57 e = .matched ↔ confirmed check_5dcb054b2bcb_57 e :=
  matched_iff check_5dcb054b2bcb_57 e
example : tests check_5dcb054b2bcb_57 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
