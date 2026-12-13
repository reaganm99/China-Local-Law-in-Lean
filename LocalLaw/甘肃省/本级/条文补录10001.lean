import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第十四条（节选）　在建成投运前，双方应当就供电设施的运行维护、检修、备品备件及产权处理等事项签订书面协议。
义务限定核对·所涉对象
-/
def check_ceb74e470c72_14 : Rule :=
  ⟨"在建成投运前，双方应当", .target, "就供电设施的运行维护、检修、备品备件及产权处理等事项签订书面协议"⟩
theorem rule_ceb74e470c72_14 (e : Evidence) :
    (review check_ceb74e470c72_14 e = .matched ↔
      e.scope check_ceb74e470c72_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_ceb74e470c72_14.conduct = .yes ∧ e.qualification check_ceb74e470c72_14.aspect check_ceb74e470c72_14.conduct = .yes) ∧
    (review check_ceb74e470c72_14 e = .wrongQualification ↔
      e.scope check_ceb74e470c72_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_ceb74e470c72_14.conduct = .yes ∧ e.qualification check_ceb74e470c72_14.aspect check_ceb74e470c72_14.conduct = .no) :=
  outcomes check_ceb74e470c72_14 e
example : tests check_ceb74e470c72_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第四十二条（节选）　兰州市、白银市人民政府和兰州、白银高新区管委会应当坚持全面深化改革，持续深化简政放权、放管结合、优化服务，加强和规范事中事后监管，着力提升政务服务能力和水平，积极推动法治化营商环境建设。
义务限定核对·原则要求
-/
def check_32685eeb93e6_42 : Rule :=
  ⟨"兰州市、白银市人民政府和兰州、白银高新区管委会应当", .principle, "坚持全面深化改革，持续深化简政放权、放管结合、优化服务，加强和规范事中事后监管，着力提升政务服务能力和水平，积极推动法治化营商环境建设"⟩
theorem rule_32685eeb93e6_42 (e : Evidence) :
    (review check_32685eeb93e6_42 e = .matched ↔
      e.scope check_32685eeb93e6_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_32685eeb93e6_42.conduct = .yes ∧ e.qualification check_32685eeb93e6_42.aspect check_32685eeb93e6_42.conduct = .yes) ∧
    (review check_32685eeb93e6_42 e = .wrongQualification ↔
      e.scope check_32685eeb93e6_42.context = .yes ∧ e.linked = .yes ∧
      e.action check_32685eeb93e6_42.conduct = .yes ∧ e.qualification check_32685eeb93e6_42.aspect check_32685eeb93e6_42.conduct = .no) :=
  outcomes check_32685eeb93e6_42 e
example : tests check_32685eeb93e6_42 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第六条（节选）　报刊、广播、电视、互联网等媒体应当及时、客观报道见义勇为先进事迹，刊播见义勇为公益广告，宣传和弘扬见义勇为精神。
义务限定核对·时机与频次
-/
def check_17d1838a5481_6 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体应当", .timing, "及时、客观报道见义勇为先进事迹，刊播见义勇为公益广告，宣传和弘扬见义勇为精神"⟩
theorem rule_17d1838a5481_6 (e : Evidence) :
    (review check_17d1838a5481_6 e = .matched ↔
      e.scope check_17d1838a5481_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_17d1838a5481_6.conduct = .yes ∧ e.qualification check_17d1838a5481_6.aspect check_17d1838a5481_6.conduct = .yes) ∧
    (review check_17d1838a5481_6 e = .wrongQualification ↔
      e.scope check_17d1838a5481_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_17d1838a5481_6.conduct = .yes ∧ e.qualification check_17d1838a5481_6.aspect check_17d1838a5481_6.conduct = .no) :=
  outcomes check_17d1838a5481_6 e
example : tests check_17d1838a5481_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十条（节选）　选举主持人应当向到站、到会的选民或者代表报告或者公布本选区或者本次会议应选代表的名额和正式代表候选人名单，说明写票方法和注意事项。
义务限定核对·接收方
-/
def check_c41837ddbaee_40 : Rule :=
  ⟨"选举主持人应当", .recipient, "向到站、到会的选民或者代表报告或者公布本选区或者本次会议应选代表的名额和正式代表候选人名单，说明写票方法和注意事项"⟩
theorem rule_c41837ddbaee_40 (e : Evidence) :
    (review check_c41837ddbaee_40 e = .matched ↔
      e.scope check_c41837ddbaee_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_c41837ddbaee_40.conduct = .yes ∧ e.qualification check_c41837ddbaee_40.aspect check_c41837ddbaee_40.conduct = .yes) ∧
    (review check_c41837ddbaee_40 e = .wrongQualification ↔
      e.scope check_c41837ddbaee_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_c41837ddbaee_40.conduct = .yes ∧ e.qualification check_c41837ddbaee_40.aspect check_c41837ddbaee_40.conduct = .no) :=
  outcomes check_c41837ddbaee_40 e
example : tests check_c41837ddbaee_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十一条（节选）　专题询问应当坚持问题导向，增强针对性、实效性，积极回应社会关切。
义务限定核对·原则要求
-/
def check_e774851a4655_61 : Rule :=
  ⟨"专题询问应当", .principle, "坚持问题导向，增强针对性、实效性，积极回应社会关切"⟩
theorem rule_e774851a4655_61 (e : Evidence) :
    (review check_e774851a4655_61 e = .matched ↔
      e.scope check_e774851a4655_61.context = .yes ∧ e.linked = .yes ∧
      e.action check_e774851a4655_61.conduct = .yes ∧ e.qualification check_e774851a4655_61.aspect check_e774851a4655_61.conduct = .yes) ∧
    (review check_e774851a4655_61 e = .wrongQualification ↔
      e.scope check_e774851a4655_61.context = .yes ∧ e.linked = .yes ∧
      e.action check_e774851a4655_61.conduct = .yes ∧ e.qualification check_e774851a4655_61.aspect check_e774851a4655_61.conduct = .no) :=
  outcomes check_e774851a4655_61 e
example : tests check_e774851a4655_61 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十四条（节选）　广播电视节目应当由广播电台、电视台以及省广播电视行政部门批准设立的广播电视节目制作经营单位制作。
义务限定核对·实施方
-/
def check_f2d1f22e0c42_14 : Rule :=
  ⟨"广播电视节目应当", .executor, "由广播电台、电视台以及省广播电视行政部门批准设立的广播电视节目制作经营单位制作"⟩
theorem rule_f2d1f22e0c42_14 (e : Evidence) :
    (review check_f2d1f22e0c42_14 e = .matched ↔
      e.scope check_f2d1f22e0c42_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_f2d1f22e0c42_14.conduct = .yes ∧ e.qualification check_f2d1f22e0c42_14.aspect check_f2d1f22e0c42_14.conduct = .yes) ∧
    (review check_f2d1f22e0c42_14 e = .wrongQualification ↔
      e.scope check_f2d1f22e0c42_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_f2d1f22e0c42_14.conduct = .yes ∧ e.qualification check_f2d1f22e0c42_14.aspect check_f2d1f22e0c42_14.conduct = .no) :=
  outcomes check_f2d1f22e0c42_14 e
example : tests check_f2d1f22e0c42_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第七条（节选）　建设、勘察、设计、施工、监理等建设工程责任主体及其法定代表人、项目负责人应当在工程设计使用年限内对因其原因造成的质量问题承担相应责任。
义务限定核对·时间地点或场合
-/
def check_40eb5e28222a_7 : Rule :=
  ⟨"建设、勘察、设计、施工、监理等建设工程责任主体及其法定代表人、项目负责人应当", .occasion, "在工程设计使用年限内对因其原因造成的质量问题承担相应责任"⟩
theorem rule_40eb5e28222a_7 (e : Evidence) :
    (review check_40eb5e28222a_7 e = .matched ↔
      e.scope check_40eb5e28222a_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_40eb5e28222a_7.conduct = .yes ∧ e.qualification check_40eb5e28222a_7.aspect check_40eb5e28222a_7.conduct = .yes) ∧
    (review check_40eb5e28222a_7 e = .wrongQualification ↔
      e.scope check_40eb5e28222a_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_40eb5e28222a_7.conduct = .yes ∧ e.qualification check_40eb5e28222a_7.aspect check_40eb5e28222a_7.conduct = .no) :=
  outcomes check_40eb5e28222a_7 e
example : tests check_40eb5e28222a_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第四条（节选）　文明行为的促进应当坚持党委统一领导、政府组织推进、部门各负其责、社会共同参与，实现共建、共治、共享。
义务限定核对·原则要求
-/
def check_7b990d1ddba2_4 : Rule :=
  ⟨"文明行为的促进应当", .principle, "坚持党委统一领导、政府组织推进、部门各负其责、社会共同参与，实现共建、共治、共享"⟩
theorem rule_7b990d1ddba2_4 (e : Evidence) :
    (review check_7b990d1ddba2_4 e = .matched ↔
      e.scope check_7b990d1ddba2_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_7b990d1ddba2_4.conduct = .yes ∧ e.qualification check_7b990d1ddba2_4.aspect check_7b990d1ddba2_4.conduct = .yes) ∧
    (review check_7b990d1ddba2_4 e = .wrongQualification ↔
      e.scope check_7b990d1ddba2_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_7b990d1ddba2_4.conduct = .yes ∧ e.qualification check_7b990d1ddba2_4.aspect check_7b990d1ddba2_4.conduct = .no) :=
  outcomes check_7b990d1ddba2_4 e
example : tests check_7b990d1ddba2_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十一条（节选）　地方标准、团体标准和企业标准应当按照国务院标准化行政主管部门公布的编号规则进行编号。
义务限定核对·依据或标准
-/
def check_b3cc62ac21d0_21 : Rule :=
  ⟨"地方标准、团体标准和企业标准应当", .basis, "按照国务院标准化行政主管部门公布的编号规则进行编号"⟩
theorem rule_b3cc62ac21d0_21 (e : Evidence) :
    (review check_b3cc62ac21d0_21 e = .matched ↔
      e.scope check_b3cc62ac21d0_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3cc62ac21d0_21.conduct = .yes ∧ e.qualification check_b3cc62ac21d0_21.aspect check_b3cc62ac21d0_21.conduct = .yes) ∧
    (review check_b3cc62ac21d0_21 e = .wrongQualification ↔
      e.scope check_b3cc62ac21d0_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3cc62ac21d0_21.conduct = .yes ∧ e.qualification check_b3cc62ac21d0_21.aspect check_b3cc62ac21d0_21.conduct = .no) :=
  outcomes check_b3cc62ac21d0_21 e
example : tests check_b3cc62ac21d0_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第二十七条（节选）　改动、迁移或者拆除电信设施应当坚持先建设后拆除的原则，确保电信网络畅通。
义务限定核对·原则要求
-/
def check_2b94c47f8c63_27 : Rule :=
  ⟨"改动、迁移或者拆除电信设施应当", .principle, "坚持先建设后拆除的原则，确保电信网络畅通"⟩
theorem rule_2b94c47f8c63_27 (e : Evidence) :
    (review check_2b94c47f8c63_27 e = .matched ↔
      e.scope check_2b94c47f8c63_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_2b94c47f8c63_27.conduct = .yes ∧ e.qualification check_2b94c47f8c63_27.aspect check_2b94c47f8c63_27.conduct = .yes) ∧
    (review check_2b94c47f8c63_27 e = .wrongQualification ↔
      e.scope check_2b94c47f8c63_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_2b94c47f8c63_27.conduct = .yes ∧ e.qualification check_2b94c47f8c63_27.aspect check_2b94c47f8c63_27.conduct = .no) :=
  outcomes check_2b94c47f8c63_27 e
example : tests check_2b94c47f8c63_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第五十六条（节选）　政务诚信记录应当作为公职人员考核、任用和奖惩的重要依据。
义务限定核对·用途限定
-/
def check_8569de9331d4_56 : Rule :=
  ⟨"政务诚信记录应当", .purpose, "作为公职人员考核、任用和奖惩的重要依据"⟩
theorem rule_8569de9331d4_56 (e : Evidence) :
    (review check_8569de9331d4_56 e = .matched ↔
      e.scope check_8569de9331d4_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_8569de9331d4_56.conduct = .yes ∧ e.qualification check_8569de9331d4_56.aspect check_8569de9331d4_56.conduct = .yes) ∧
    (review check_8569de9331d4_56 e = .wrongQualification ↔
      e.scope check_8569de9331d4_56.context = .yes ∧ e.linked = .yes ∧
      e.action check_8569de9331d4_56.conduct = .yes ∧ e.qualification check_8569de9331d4_56.aspect check_8569de9331d4_56.conduct = .no) :=
  outcomes check_8569de9331d4_56 e
example : tests check_8569de9331d4_56 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第十条（节选）　活动周期间社会各界应当根据活动主题，结合实际开展科普活动。
义务限定核对·依据或标准
-/
def check_2745e50a0608_10 : Rule :=
  ⟨"活动周期间社会各界应当", .basis, "根据活动主题，结合实际开展科普活动"⟩
theorem rule_2745e50a0608_10 (e : Evidence) :
    (review check_2745e50a0608_10 e = .matched ↔
      e.scope check_2745e50a0608_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_2745e50a0608_10.conduct = .yes ∧ e.qualification check_2745e50a0608_10.aspect check_2745e50a0608_10.conduct = .yes) ∧
    (review check_2745e50a0608_10 e = .wrongQualification ↔
      e.scope check_2745e50a0608_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_2745e50a0608_10.conduct = .yes ∧ e.qualification check_2745e50a0608_10.aspect check_2745e50a0608_10.conduct = .no) :=
  outcomes check_2745e50a0608_10 e
example : tests check_2745e50a0608_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第十六条（节选）　法律、行政法规对开展志愿服务活动有职业资格要求的，志愿者应当依法取得相应的资格，其志愿服务行为受法律保护。
义务限定核对·依据或标准
-/
def check_1fd4b000f950_16 : Rule :=
  ⟨"法律、行政法规对开展志愿服务活动有职业资格要求的，志愿者应当", .basis, "依法取得相应的资格，其志愿服务行为受法律保护"⟩
theorem rule_1fd4b000f950_16 (e : Evidence) :
    (review check_1fd4b000f950_16 e = .matched ↔
      e.scope check_1fd4b000f950_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_1fd4b000f950_16.conduct = .yes ∧ e.qualification check_1fd4b000f950_16.aspect check_1fd4b000f950_16.conduct = .yes) ∧
    (review check_1fd4b000f950_16 e = .wrongQualification ↔
      e.scope check_1fd4b000f950_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_1fd4b000f950_16.conduct = .yes ∧ e.qualification check_1fd4b000f950_16.aspect check_1fd4b000f950_16.conduct = .no) :=
  outcomes check_1fd4b000f950_16 e
example : tests check_1fd4b000f950_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第十二条（节选）　职工代表大会民主评议的结果应当作为有关人员考核、奖惩、任免的重要依据。
义务限定核对·用途限定
-/
def check_90463e8bf2b2_12 : Rule :=
  ⟨"职工代表大会民主评议的结果应当", .purpose, "作为有关人员考核、奖惩、任免的重要依据"⟩
theorem rule_90463e8bf2b2_12 (e : Evidence) :
    (review check_90463e8bf2b2_12 e = .matched ↔
      e.scope check_90463e8bf2b2_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_90463e8bf2b2_12.conduct = .yes ∧ e.qualification check_90463e8bf2b2_12.aspect check_90463e8bf2b2_12.conduct = .yes) ∧
    (review check_90463e8bf2b2_12 e = .wrongQualification ↔
      e.scope check_90463e8bf2b2_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_90463e8bf2b2_12.conduct = .yes ∧ e.qualification check_90463e8bf2b2_12.aspect check_90463e8bf2b2_12.conduct = .no) :=
  outcomes check_90463e8bf2b2_12 e
example : tests check_90463e8bf2b2_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第三十二条（节选）　机动车驾驶人驾驶机动车应当依法取得并随身携带机动车驾驶证，按照驾驶证载明的准驾车型驾驶机动车。
义务限定核对·依据或标准
-/
def check_00d78b626194_32 : Rule :=
  ⟨"机动车驾驶人驾驶机动车应当", .basis, "依法取得并随身携带机动车驾驶证，按照驾驶证载明的准驾车型驾驶机动车"⟩
theorem rule_00d78b626194_32 (e : Evidence) :
    (review check_00d78b626194_32 e = .matched ↔
      e.scope check_00d78b626194_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_00d78b626194_32.conduct = .yes ∧ e.qualification check_00d78b626194_32.aspect check_00d78b626194_32.conduct = .yes) ∧
    (review check_00d78b626194_32 e = .wrongQualification ↔
      e.scope check_00d78b626194_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_00d78b626194_32.conduct = .yes ∧ e.qualification check_00d78b626194_32.aspect check_00d78b626194_32.conduct = .no) :=
  outcomes check_00d78b626194_32 e
example : tests check_00d78b626194_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第二十一条（节选）　食品小作坊生产加工的散装食品应当在散装食品的容器、外包装或者外置标签牌上标明食品名称、生产日期、保质期、贮存条件以及食品小作坊的名称、地址、联系方式等信息。
义务限定核对·时间地点或场合
-/
def check_7331dedaea1a_21 : Rule :=
  ⟨"食品小作坊生产加工的散装食品应当", .occasion, "在散装食品的容器、外包装或者外置标签牌上标明食品名称、生产日期、保质期、贮存条件以及食品小作坊的名称、地址、联系方式等信息"⟩
theorem rule_7331dedaea1a_21 (e : Evidence) :
    (review check_7331dedaea1a_21 e = .matched ↔
      e.scope check_7331dedaea1a_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_7331dedaea1a_21.conduct = .yes ∧ e.qualification check_7331dedaea1a_21.aspect check_7331dedaea1a_21.conduct = .yes) ∧
    (review check_7331dedaea1a_21 e = .wrongQualification ↔
      e.scope check_7331dedaea1a_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_7331dedaea1a_21.conduct = .yes ∧ e.qualification check_7331dedaea1a_21.aspect check_7331dedaea1a_21.conduct = .no) :=
  outcomes check_7331dedaea1a_21 e
example : tests check_7331dedaea1a_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十七条（节选）　管委会应当根据风景名胜区规划，结合环境保护、生态恢复、森林草原防火、安全旅游和风景名胜区景点建设的需要，合理确定开放区和封闭轮休区，设置醒目标识，并予以公告。
义务限定核对·依据或标准
-/
def check_d24f97614274_17 : Rule :=
  ⟨"管委会应当", .basis, "根据风景名胜区规划，结合环境保护、生态恢复、森林草原防火、安全旅游和风景名胜区景点建设的需要，合理确定开放区和封闭轮休区，设置醒目标识，并予以公告"⟩
theorem rule_d24f97614274_17 (e : Evidence) :
    (review check_d24f97614274_17 e = .matched ↔
      e.scope check_d24f97614274_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_d24f97614274_17.conduct = .yes ∧ e.qualification check_d24f97614274_17.aspect check_d24f97614274_17.conduct = .yes) ∧
    (review check_d24f97614274_17 e = .wrongQualification ↔
      e.scope check_d24f97614274_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_d24f97614274_17.conduct = .yes ∧ e.qualification check_d24f97614274_17.aspect check_d24f97614274_17.conduct = .no) :=
  outcomes check_d24f97614274_17 e
example : tests check_d24f97614274_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
