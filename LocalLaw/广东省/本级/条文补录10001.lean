import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十七条（节选）　自贸试验区应当在国家确定的框架下，推进粤港澳服务贸易自由化，在金融服务、交通航运服务、商贸服务、专业服务、科技文化服务和社会服务等领域，取消或者放宽对港澳投资者资质要求、股比限制、经营范围等准入限制措施。
义务限定核对·时间地点或场合
-/
def check_15853e7aa7af_47 : Rule :=
  ⟨"自贸试验区应当", .occasion, "在国家确定的框架下，推进粤港澳服务贸易自由化，在金融服务、交通航运服务、商贸服务、专业服务、科技文化服务和社会服务等领域，取消或者放宽对港澳投资者资质要求、股比限制、经营范围等准入限制措施"⟩
theorem rule_15853e7aa7af_47 (e : Evidence) :
    (review check_15853e7aa7af_47 e = .matched ↔
      e.scope check_15853e7aa7af_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_15853e7aa7af_47.conduct = .yes ∧ e.qualification check_15853e7aa7af_47.aspect check_15853e7aa7af_47.conduct = .yes) ∧
    (review check_15853e7aa7af_47 e = .wrongQualification ↔
      e.scope check_15853e7aa7af_47.context = .yes ∧ e.linked = .yes ∧
      e.action check_15853e7aa7af_47.conduct = .yes ∧ e.qualification check_15853e7aa7af_47.aspect check_15853e7aa7af_47.conduct = .no) :=
  outcomes check_15853e7aa7af_47 e
example : tests check_15853e7aa7af_47 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第十七条（节选）　县级以上人民政府有关部门对中小企业实施日常监督检查应当依法进行，随机抽取检查对象、随机选派执法检查人员。
义务限定核对·依据或标准
-/
def check_319a5831a2b3_17 : Rule :=
  ⟨"县级以上人民政府有关部门对中小企业实施日常监督检查应当", .basis, "依法进行，随机抽取检查对象、随机选派执法检查人员"⟩
theorem rule_319a5831a2b3_17 (e : Evidence) :
    (review check_319a5831a2b3_17 e = .matched ↔
      e.scope check_319a5831a2b3_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_319a5831a2b3_17.conduct = .yes ∧ e.qualification check_319a5831a2b3_17.aspect check_319a5831a2b3_17.conduct = .yes) ∧
    (review check_319a5831a2b3_17 e = .wrongQualification ↔
      e.scope check_319a5831a2b3_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_319a5831a2b3_17.conduct = .yes ∧ e.qualification check_319a5831a2b3_17.aspect check_319a5831a2b3_17.conduct = .no) :=
  outcomes check_319a5831a2b3_17 e
example : tests check_319a5831a2b3_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第三十一条（节选）　综合性公园和有条件的景区应当对公众晨练晚练活动免费开放，并公告开放时间。
义务限定核对·所涉对象
-/
def check_38b348623363_31 : Rule :=
  ⟨"综合性公园和有条件的景区应当", .target, "对公众晨练晚练活动免费开放，并公告开放时间"⟩
theorem rule_38b348623363_31 (e : Evidence) :
    (review check_38b348623363_31 e = .matched ↔
      e.scope check_38b348623363_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_38b348623363_31.conduct = .yes ∧ e.qualification check_38b348623363_31.aspect check_38b348623363_31.conduct = .yes) ∧
    (review check_38b348623363_31 e = .wrongQualification ↔
      e.scope check_38b348623363_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_38b348623363_31.conduct = .yes ∧ e.qualification check_38b348623363_31.aspect check_38b348623363_31.conduct = .no) :=
  outcomes check_38b348623363_31 e
example : tests check_38b348623363_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第三条（节选）　人大常委会讨论、决定重大事项应当坚持中国共产党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，围绕中心、服务大局，从国情和实际出发，正确有效行使宪法和法律赋予的职权。
义务限定核对·原则要求
-/
def check_5feec32a7dcd_3 : Rule :=
  ⟨"人大常委会讨论、决定重大事项应当", .principle, "坚持中国共产党的领导、人民当家作主、依法治国有机统一，坚持科学决策、民主决策、依法决策，围绕中心、服务大局，从国情和实际出发，正确有效行使宪法和法律赋予的职权"⟩
theorem rule_5feec32a7dcd_3 (e : Evidence) :
    (review check_5feec32a7dcd_3 e = .matched ↔
      e.scope check_5feec32a7dcd_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5feec32a7dcd_3.conduct = .yes ∧ e.qualification check_5feec32a7dcd_3.aspect check_5feec32a7dcd_3.conduct = .yes) ∧
    (review check_5feec32a7dcd_3 e = .wrongQualification ↔
      e.scope check_5feec32a7dcd_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_5feec32a7dcd_3.conduct = .yes ∧ e.qualification check_5feec32a7dcd_3.aspect check_5feec32a7dcd_3.conduct = .no) :=
  outcomes check_5feec32a7dcd_3 e
example : tests check_5feec32a7dcd_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第七条（节选）　法律、法规规定须由人大常委会讨论、决定的重大事项，有关方面应当依法及时提出。
义务限定核对·依据或标准
-/
def check_5feec32a7dcd_7 : Rule :=
  ⟨"法律、法规规定须由人大常委会讨论、决定的重大事项，有关方面应当", .basis, "依法及时提出"⟩
theorem rule_5feec32a7dcd_7 (e : Evidence) :
    (review check_5feec32a7dcd_7 e = .matched ↔
      e.scope check_5feec32a7dcd_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_5feec32a7dcd_7.conduct = .yes ∧ e.qualification check_5feec32a7dcd_7.aspect check_5feec32a7dcd_7.conduct = .yes) ∧
    (review check_5feec32a7dcd_7 e = .wrongQualification ↔
      e.scope check_5feec32a7dcd_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_5feec32a7dcd_7.conduct = .yes ∧ e.qualification check_5feec32a7dcd_7.aspect check_5feec32a7dcd_7.conduct = .no) :=
  outcomes check_5feec32a7dcd_7 e
example : tests check_5feec32a7dcd_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第十六条（节选）　本省行政区域内服役到期的燃煤发电机组应当按照有关规定关停退役。
义务限定核对·依据或标准
-/
def check_2365ca7868c5_16 : Rule :=
  ⟨"本省行政区域内服役到期的燃煤发电机组应当", .basis, "按照有关规定关停退役"⟩
theorem rule_2365ca7868c5_16 (e : Evidence) :
    (review check_2365ca7868c5_16 e = .matched ↔
      e.scope check_2365ca7868c5_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_2365ca7868c5_16.conduct = .yes ∧ e.qualification check_2365ca7868c5_16.aspect check_2365ca7868c5_16.conduct = .yes) ∧
    (review check_2365ca7868c5_16 e = .wrongQualification ↔
      e.scope check_2365ca7868c5_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_2365ca7868c5_16.conduct = .yes ∧ e.qualification check_2365ca7868c5_16.aspect check_2365ca7868c5_16.conduct = .no) :=
  outcomes check_2365ca7868c5_16 e
example : tests check_2365ca7868c5_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十一条（节选）　失业人员的遗属应当在失业人员死亡或者收到宣告失业人员死亡判决书之日起六个月内，凭本人身份证明、与失业人员的关系证明和失业人员的死亡证明，到社会保险经办机构办理领取丧葬补助金、抚恤金和失业保险金的手续。
义务限定核对·时间地点或场合
-/
def check_9a248f14b8e5_21 : Rule :=
  ⟨"失业人员的遗属应当", .occasion, "在失业人员死亡或者收到宣告失业人员死亡判决书之日起六个月内，凭本人身份证明、与失业人员的关系证明和失业人员的死亡证明，到社会保险经办机构办理领取丧葬补助金、抚恤金和失业保险金的手续"⟩
theorem rule_9a248f14b8e5_21 (e : Evidence) :
    (review check_9a248f14b8e5_21 e = .matched ↔
      e.scope check_9a248f14b8e5_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a248f14b8e5_21.conduct = .yes ∧ e.qualification check_9a248f14b8e5_21.aspect check_9a248f14b8e5_21.conduct = .yes) ∧
    (review check_9a248f14b8e5_21 e = .wrongQualification ↔
      e.scope check_9a248f14b8e5_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_9a248f14b8e5_21.conduct = .yes ∧ e.qualification check_9a248f14b8e5_21.aspect check_9a248f14b8e5_21.conduct = .no) :=
  outcomes check_9a248f14b8e5_21 e
example : tests check_9a248f14b8e5_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第三十三条（节选）　各级工会经费收支和财产管理情况应当由同级工会经费审查委员会审查，并且定期向会员大会或者会员代表大会报告，接受监督。
义务限定核对·实施方
-/
def check_9aa041a76dfb_33 : Rule :=
  ⟨"各级工会经费收支和财产管理情况应当", .executor, "由同级工会经费审查委员会审查，并且定期向会员大会或者会员代表大会报告，接受监督"⟩
theorem rule_9aa041a76dfb_33 (e : Evidence) :
    (review check_9aa041a76dfb_33 e = .matched ↔
      e.scope check_9aa041a76dfb_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_9aa041a76dfb_33.conduct = .yes ∧ e.qualification check_9aa041a76dfb_33.aspect check_9aa041a76dfb_33.conduct = .yes) ∧
    (review check_9aa041a76dfb_33 e = .wrongQualification ↔
      e.scope check_9aa041a76dfb_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_9aa041a76dfb_33.conduct = .yes ∧ e.qualification check_9aa041a76dfb_33.aspect check_9aa041a76dfb_33.conduct = .no) :=
  outcomes check_9aa041a76dfb_33 e
example : tests check_9aa041a76dfb_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第二十条（节选）　律师事务所应当依法为聘用的律师、申请律师执业人员和辅助人员办理社会保险。
义务限定核对·依据或标准
-/
def check_3f7309f9e04f_20 : Rule :=
  ⟨"律师事务所应当", .basis, "依法为聘用的律师、申请律师执业人员和辅助人员办理社会保险"⟩
theorem rule_3f7309f9e04f_20 (e : Evidence) :
    (review check_3f7309f9e04f_20 e = .matched ↔
      e.scope check_3f7309f9e04f_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_3f7309f9e04f_20.conduct = .yes ∧ e.qualification check_3f7309f9e04f_20.aspect check_3f7309f9e04f_20.conduct = .yes) ∧
    (review check_3f7309f9e04f_20 e = .wrongQualification ↔
      e.scope check_3f7309f9e04f_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_3f7309f9e04f_20.conduct = .yes ∧ e.qualification check_3f7309f9e04f_20.aspect check_3f7309f9e04f_20.conduct = .no) :=
  outcomes check_3f7309f9e04f_20 e
example : tests check_3f7309f9e04f_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第四条（节选）　发展循环经济应当坚持以企业为主体，政府推动、市场引导、公众参与相结合的原则。
义务限定核对·原则要求
-/
def check_c16cb11b4deb_4 : Rule :=
  ⟨"发展循环经济应当", .principle, "坚持以企业为主体，政府推动、市场引导、公众参与相结合的原则"⟩
theorem rule_c16cb11b4deb_4 (e : Evidence) :
    (review check_c16cb11b4deb_4 e = .matched ↔
      e.scope check_c16cb11b4deb_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_c16cb11b4deb_4.conduct = .yes ∧ e.qualification check_c16cb11b4deb_4.aspect check_c16cb11b4deb_4.conduct = .yes) ∧
    (review check_c16cb11b4deb_4 e = .wrongQualification ↔
      e.scope check_c16cb11b4deb_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_c16cb11b4deb_4.conduct = .yes ∧ e.qualification check_c16cb11b4deb_4.aspect check_c16cb11b4deb_4.conduct = .no) :=
  outcomes check_c16cb11b4deb_4 e
example : tests check_c16cb11b4deb_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第十三条（节选）　封山育林应当根据当地群众生产、生活需要和封育条件等具体情况，实行全封、半封或者轮封。
义务限定核对·依据或标准
-/
def check_5507fd7bc510_13 : Rule :=
  ⟨"封山育林应当", .basis, "根据当地群众生产、生活需要和封育条件等具体情况，实行全封、半封或者轮封"⟩
theorem rule_5507fd7bc510_13 (e : Evidence) :
    (review check_5507fd7bc510_13 e = .matched ↔
      e.scope check_5507fd7bc510_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_5507fd7bc510_13.conduct = .yes ∧ e.qualification check_5507fd7bc510_13.aspect check_5507fd7bc510_13.conduct = .yes) ∧
    (review check_5507fd7bc510_13 e = .wrongQualification ↔
      e.scope check_5507fd7bc510_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_5507fd7bc510_13.conduct = .yes ∧ e.qualification check_5507fd7bc510_13.aspect check_5507fd7bc510_13.conduct = .no) :=
  outcomes check_5507fd7bc510_13 e
example : tests check_5507fd7bc510_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第四十条（节选）　用人单位破产、解散或者撤销的，经依法清算后的财产应当用于优先支付劳动者工资、社会保险费。
义务限定核对·用途限定
-/
def check_f9550d03b971_40 : Rule :=
  ⟨"用人单位破产、解散或者撤销的，经依法清算后的财产应当", .purpose, "用于优先支付劳动者工资、社会保险费"⟩
theorem rule_f9550d03b971_40 (e : Evidence) :
    (review check_f9550d03b971_40 e = .matched ↔
      e.scope check_f9550d03b971_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9550d03b971_40.conduct = .yes ∧ e.qualification check_f9550d03b971_40.aspect check_f9550d03b971_40.conduct = .yes) ∧
    (review check_f9550d03b971_40 e = .wrongQualification ↔
      e.scope check_f9550d03b971_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_f9550d03b971_40.conduct = .yes ∧ e.qualification check_f9550d03b971_40.aspect check_f9550d03b971_40.conduct = .no) :=
  outcomes check_f9550d03b971_40 e
example : tests check_f9550d03b971_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第六条（节选）　房地产评估业务应当由房地产评估机构承办。
义务限定核对·实施方
-/
def check_975a2db0da3d_6 : Rule :=
  ⟨"房地产评估业务应当", .executor, "由房地产评估机构承办"⟩
theorem rule_975a2db0da3d_6 (e : Evidence) :
    (review check_975a2db0da3d_6 e = .matched ↔
      e.scope check_975a2db0da3d_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_975a2db0da3d_6.conduct = .yes ∧ e.qualification check_975a2db0da3d_6.aspect check_975a2db0da3d_6.conduct = .yes) ∧
    (review check_975a2db0da3d_6 e = .wrongQualification ↔
      e.scope check_975a2db0da3d_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_975a2db0da3d_6.conduct = .yes ∧ e.qualification check_975a2db0da3d_6.aspect check_975a2db0da3d_6.conduct = .no) :=
  outcomes check_975a2db0da3d_6 e
example : tests check_975a2db0da3d_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第三条（节选）　实施河湖长制应当坚持生态优先、绿色发展，流域统筹、系统治理，党政领导、部门联动，问题导向、因地制宜，强化监督、严格考核的原则。
义务限定核对·原则要求
-/
def check_acca8ae37184_3 : Rule :=
  ⟨"实施河湖长制应当", .principle, "坚持生态优先、绿色发展，流域统筹、系统治理，党政领导、部门联动，问题导向、因地制宜，强化监督、严格考核的原则"⟩
theorem rule_acca8ae37184_3 (e : Evidence) :
    (review check_acca8ae37184_3 e = .matched ↔
      e.scope check_acca8ae37184_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_acca8ae37184_3.conduct = .yes ∧ e.qualification check_acca8ae37184_3.aspect check_acca8ae37184_3.conduct = .yes) ∧
    (review check_acca8ae37184_3 e = .wrongQualification ↔
      e.scope check_acca8ae37184_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_acca8ae37184_3.conduct = .yes ∧ e.qualification check_acca8ae37184_3.aspect check_acca8ae37184_3.conduct = .no) :=
  outcomes check_acca8ae37184_3 e
example : tests check_acca8ae37184_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第十条（节选）　建立地理信息系统或者建立需要使用地理信息数据的其他信息系统，必须采用符合国家标准的基础地理信息数据。
义务限定核对·行为方式
-/
def check_ba3a17fc959b_10 : Rule :=
  ⟨"建立地理信息系统或者建立需要使用地理信息数据的其他信息系统，必须", .means, "采用符合国家标准的基础地理信息数据"⟩
theorem rule_ba3a17fc959b_10 (e : Evidence) :
    (review check_ba3a17fc959b_10 e = .matched ↔
      e.scope check_ba3a17fc959b_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ba3a17fc959b_10.conduct = .yes ∧ e.qualification check_ba3a17fc959b_10.aspect check_ba3a17fc959b_10.conduct = .yes) ∧
    (review check_ba3a17fc959b_10 e = .wrongQualification ↔
      e.scope check_ba3a17fc959b_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_ba3a17fc959b_10.conduct = .yes ∧ e.qualification check_ba3a17fc959b_10.aspect check_ba3a17fc959b_10.conduct = .no) :=
  outcomes check_ba3a17fc959b_10 e
example : tests check_ba3a17fc959b_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第五条（节选）　社会力量参与救灾应当在当地人民政府统一组织、协调和指挥下有序开展。
义务限定核对·时间地点或场合
-/
def check_2602c837660d_5 : Rule :=
  ⟨"社会力量参与救灾应当", .occasion, "在当地人民政府统一组织、协调和指挥下有序开展"⟩
theorem rule_2602c837660d_5 (e : Evidence) :
    (review check_2602c837660d_5 e = .matched ↔
      e.scope check_2602c837660d_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_2602c837660d_5.conduct = .yes ∧ e.qualification check_2602c837660d_5.aspect check_2602c837660d_5.conduct = .yes) ∧
    (review check_2602c837660d_5 e = .wrongQualification ↔
      e.scope check_2602c837660d_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_2602c837660d_5.conduct = .yes ∧ e.qualification check_2602c837660d_5.aspect check_2602c837660d_5.conduct = .no) :=
  outcomes check_2602c837660d_5 e
example : tests check_2602c837660d_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第六条（节选）　省红十字会应当在中国红十字会总会统一协调和指导下，加强与香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作。
义务限定核对·时间地点或场合
-/
def check_fc2036c8f60a_6 : Rule :=
  ⟨"省红十字会应当", .occasion, "在中国红十字会总会统一协调和指导下，加强与香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作"⟩
theorem rule_fc2036c8f60a_6 (e : Evidence) :
    (review check_fc2036c8f60a_6 e = .matched ↔
      e.scope check_fc2036c8f60a_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc2036c8f60a_6.conduct = .yes ∧ e.qualification check_fc2036c8f60a_6.aspect check_fc2036c8f60a_6.conduct = .yes) ∧
    (review check_fc2036c8f60a_6 e = .wrongQualification ↔
      e.scope check_fc2036c8f60a_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_fc2036c8f60a_6.conduct = .yes ∧ e.qualification check_fc2036c8f60a_6.aspect check_fc2036c8f60a_6.conduct = .no) :=
  outcomes check_fc2036c8f60a_6 e
example : tests check_fc2036c8f60a_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第三十一条（节选）　评议考核结果应当作为领导成员、行政执法人员工作绩效评估、职务调整和奖惩的依据。
义务限定核对·用途限定
-/
def check_42a641fe546f_31 : Rule :=
  ⟨"评议考核结果应当", .purpose, "作为领导成员、行政执法人员工作绩效评估、职务调整和奖惩的依据"⟩
theorem rule_42a641fe546f_31 (e : Evidence) :
    (review check_42a641fe546f_31 e = .matched ↔
      e.scope check_42a641fe546f_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a641fe546f_31.conduct = .yes ∧ e.qualification check_42a641fe546f_31.aspect check_42a641fe546f_31.conduct = .yes) ∧
    (review check_42a641fe546f_31 e = .wrongQualification ↔
      e.scope check_42a641fe546f_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_42a641fe546f_31.conduct = .yes ∧ e.qualification check_42a641fe546f_31.aspect check_42a641fe546f_31.conduct = .no) :=
  outcomes check_42a641fe546f_31 e
example : tests check_42a641fe546f_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

end LocalLaw.Supplement
