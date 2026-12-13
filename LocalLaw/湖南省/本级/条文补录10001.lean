import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第二十三条（节选）　选民一般应当在本人户口所在地或者工作单位的一个选区登记。
义务限定核对·时间地点或场合
-/
def check_27397d0c188a_23 : Rule :=
  ⟨"选民一般应当", .occasion, "在本人户口所在地或者工作单位的一个选区登记"⟩
theorem rule_27397d0c188a_23 (e : Evidence) :
    (review check_27397d0c188a_23 e = .matched ↔
      e.scope check_27397d0c188a_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_27397d0c188a_23.conduct = .yes ∧ e.qualification check_27397d0c188a_23.aspect check_27397d0c188a_23.conduct = .yes) ∧
    (review check_27397d0c188a_23 e = .wrongQualification ↔
      e.scope check_27397d0c188a_23.context = .yes ∧ e.linked = .yes ∧
      e.action check_27397d0c188a_23.conduct = .yes ∧ e.qualification check_27397d0c188a_23.aspect check_27397d0c188a_23.conduct = .no) :=
  outcomes check_27397d0c188a_23 e
example : tests check_27397d0c188a_23 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第十八条（节选）　列入常务委员会会议建议议程的地方性法规案，除特殊情况外，常务委员会法制工作委员会应当在常务委员会会议举行的七日前将法规草案发给常务委员会组成人员。
义务限定核对·时间地点或场合
-/
def check_fc8a9b27dd84_18 : Rule :=
  ⟨"列入常务委员会会议建议议程的地方性法规案，除特殊情况外，常务委员会法制工作委员会应当", .occasion, "在常务委员会会议举行的七日前将法规草案发给常务委员会组成人员"⟩
theorem rule_fc8a9b27dd84_18 (e : Evidence) :
    (review check_fc8a9b27dd84_18 e = .matched ↔
      e.scope check_fc8a9b27dd84_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc8a9b27dd84_18.conduct = .yes ∧ e.qualification check_fc8a9b27dd84_18.aspect check_fc8a9b27dd84_18.conduct = .yes) ∧
    (review check_fc8a9b27dd84_18 e = .wrongQualification ↔
      e.scope check_fc8a9b27dd84_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc8a9b27dd84_18.conduct = .yes ∧ e.qualification check_fc8a9b27dd84_18.aspect check_fc8a9b27dd84_18.conduct = .no) :=
  outcomes check_fc8a9b27dd84_18 e
example : tests check_fc8a9b27dd84_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第五十条（节选）　城市维护建设税、城市基础设施配套费应当按照省人民政府规定比例用于城市学校建设。
义务限定核对·依据或标准
-/
def check_86fa7b368847_50 : Rule :=
  ⟨"城市维护建设税、城市基础设施配套费应当", .basis, "按照省人民政府规定比例用于城市学校建设"⟩
theorem rule_86fa7b368847_50 (e : Evidence) :
    (review check_86fa7b368847_50 e = .matched ↔
      e.scope check_86fa7b368847_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_86fa7b368847_50.conduct = .yes ∧ e.qualification check_86fa7b368847_50.aspect check_86fa7b368847_50.conduct = .yes) ∧
    (review check_86fa7b368847_50 e = .wrongQualification ↔
      e.scope check_86fa7b368847_50.context = .yes ∧ e.linked = .yes ∧
      e.action check_86fa7b368847_50.conduct = .yes ∧ e.qualification check_86fa7b368847_50.aspect check_86fa7b368847_50.conduct = .no) :=
  outcomes check_86fa7b368847_50 e
example : tests check_86fa7b368847_50 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第四条（节选）　单位的会计核算必须按照国家统一会计制度规定的会计处理方法进行，保证会计指标口径一致、相互可比。
义务限定核对·依据或标准
-/
def check_a645d43621d8_4 : Rule :=
  ⟨"单位的会计核算必须", .basis, "按照国家统一会计制度规定的会计处理方法进行，保证会计指标口径一致、相互可比"⟩
theorem rule_a645d43621d8_4 (e : Evidence) :
    (review check_a645d43621d8_4 e = .matched ↔
      e.scope check_a645d43621d8_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_a645d43621d8_4.conduct = .yes ∧ e.qualification check_a645d43621d8_4.aspect check_a645d43621d8_4.conduct = .yes) ∧
    (review check_a645d43621d8_4 e = .wrongQualification ↔
      e.scope check_a645d43621d8_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_a645d43621d8_4.conduct = .yes ∧ e.qualification check_a645d43621d8_4.aspect check_a645d43621d8_4.conduct = .no) :=
  outcomes check_a645d43621d8_4 e
example : tests check_a645d43621d8_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第三十五条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当参照本规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
义务限定核对·依据或标准
-/
def check_b35fcc6b4aaa_35 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当", .basis, "参照本规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作"⟩
theorem rule_b35fcc6b4aaa_35 (e : Evidence) :
    (review check_b35fcc6b4aaa_35 e = .matched ↔
      e.scope check_b35fcc6b4aaa_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_b35fcc6b4aaa_35.conduct = .yes ∧ e.qualification check_b35fcc6b4aaa_35.aspect check_b35fcc6b4aaa_35.conduct = .yes) ∧
    (review check_b35fcc6b4aaa_35 e = .wrongQualification ↔
      e.scope check_b35fcc6b4aaa_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_b35fcc6b4aaa_35.conduct = .yes ∧ e.qualification check_b35fcc6b4aaa_35.aspect check_b35fcc6b4aaa_35.conduct = .no) :=
  outcomes check_b35fcc6b4aaa_35 e
example : tests check_b35fcc6b4aaa_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第五条（节选）　全社会应当在本月组织开展敬老、养老、助老的宣传教育活动，表彰敬老孝亲模范，在全社会形成尊重、关心、帮助老年人的行为规范和社会风尚。
义务限定核对·时间地点或场合
-/
def check_7771e2965c12_5 : Rule :=
  ⟨"全社会应当", .occasion, "在本月组织开展敬老、养老、助老的宣传教育活动，表彰敬老孝亲模范，在全社会形成尊重、关心、帮助老年人的行为规范和社会风尚"⟩
theorem rule_7771e2965c12_5 (e : Evidence) :
    (review check_7771e2965c12_5 e = .matched ↔
      e.scope check_7771e2965c12_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_7771e2965c12_5.conduct = .yes ∧ e.qualification check_7771e2965c12_5.aspect check_7771e2965c12_5.conduct = .yes) ∧
    (review check_7771e2965c12_5 e = .wrongQualification ↔
      e.scope check_7771e2965c12_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_7771e2965c12_5.conduct = .yes ∧ e.qualification check_7771e2965c12_5.aspect check_7771e2965c12_5.conduct = .no) :=
  outcomes check_7771e2965c12_5 e
example : tests check_7771e2965c12_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第三十六条（节选）　高速公路应当按照国家规定的标准以及道路条件、车流状况等因素分车道、分车型合理设置限速标志。
义务限定核对·依据或标准
-/
def check_bd2f37a387fe_36 : Rule :=
  ⟨"高速公路应当", .basis, "按照国家规定的标准以及道路条件、车流状况等因素分车道、分车型合理设置限速标志"⟩
theorem rule_bd2f37a387fe_36 (e : Evidence) :
    (review check_bd2f37a387fe_36 e = .matched ↔
      e.scope check_bd2f37a387fe_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd2f37a387fe_36.conduct = .yes ∧ e.qualification check_bd2f37a387fe_36.aspect check_bd2f37a387fe_36.conduct = .yes) ∧
    (review check_bd2f37a387fe_36 e = .wrongQualification ↔
      e.scope check_bd2f37a387fe_36.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd2f37a387fe_36.conduct = .yes ∧ e.qualification check_bd2f37a387fe_36.aspect check_bd2f37a387fe_36.conduct = .no) :=
  outcomes check_bd2f37a387fe_36 e
example : tests check_bd2f37a387fe_36 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第十一条（节选）　志愿服务活动组织者应当依法筹集、管理和使用志愿服务活动资金、物资，维护志愿者的合法权益，严格保护志愿者个人信息，为志愿者开展志愿服务活动提供必要的帮助。
义务限定核对·依据或标准
-/
def check_5f2c037b88ce_11 : Rule :=
  ⟨"志愿服务活动组织者应当", .basis, "依法筹集、管理和使用志愿服务活动资金、物资，维护志愿者的合法权益，严格保护志愿者个人信息，为志愿者开展志愿服务活动提供必要的帮助"⟩
theorem rule_5f2c037b88ce_11 (e : Evidence) :
    (review check_5f2c037b88ce_11 e = .matched ↔
      e.scope check_5f2c037b88ce_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f2c037b88ce_11.conduct = .yes ∧ e.qualification check_5f2c037b88ce_11.aspect check_5f2c037b88ce_11.conduct = .yes) ∧
    (review check_5f2c037b88ce_11 e = .wrongQualification ↔
      e.scope check_5f2c037b88ce_11.context = .yes ∧ e.linked = .yes ∧
      e.action check_5f2c037b88ce_11.conduct = .yes ∧ e.qualification check_5f2c037b88ce_11.aspect check_5f2c037b88ce_11.conduct = .no) :=
  outcomes check_5f2c037b88ce_11 e
example : tests check_5f2c037b88ce_11 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第二十条（节选）　确需兼作道路的堤顶、坝顶以及水闸工作桥等应当符合安全通行要求。
义务限定核对·依据或标准
-/
def check_d4af416641b6_20 : Rule :=
  ⟨"确需兼作道路的堤顶、坝顶以及水闸工作桥等应当", .basis, "符合安全通行要求"⟩
theorem rule_d4af416641b6_20 (e : Evidence) :
    (review check_d4af416641b6_20 e = .matched ↔
      e.scope check_d4af416641b6_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_d4af416641b6_20.conduct = .yes ∧ e.qualification check_d4af416641b6_20.aspect check_d4af416641b6_20.conduct = .yes) ∧
    (review check_d4af416641b6_20 e = .wrongQualification ↔
      e.scope check_d4af416641b6_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_d4af416641b6_20.conduct = .yes ∧ e.qualification check_d4af416641b6_20.aspect check_d4af416641b6_20.conduct = .no) :=
  outcomes check_d4af416641b6_20 e
example : tests check_d4af416641b6_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第二条（节选）　在本省行政区域内从事矿产资源勘查、开采和监督管理活动，必须遵守本条例。
义务限定核对·依据或标准
-/
def check_f909db27834b_2 : Rule :=
  ⟨"在本省行政区域内从事矿产资源勘查、开采和监督管理活动，必须", .basis, "遵守本条例"⟩
theorem rule_f909db27834b_2 (e : Evidence) :
    (review check_f909db27834b_2 e = .matched ↔
      e.scope check_f909db27834b_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_f909db27834b_2.conduct = .yes ∧ e.qualification check_f909db27834b_2.aspect check_f909db27834b_2.conduct = .yes) ∧
    (review check_f909db27834b_2 e = .wrongQualification ↔
      e.scope check_f909db27834b_2.context = .yes ∧ e.linked = .yes ∧
      e.action check_f909db27834b_2.conduct = .yes ∧ e.qualification check_f909db27834b_2.aspect check_f909db27834b_2.conduct = .no) :=
  outcomes check_f909db27834b_2 e
example : tests check_f909db27834b_2 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
