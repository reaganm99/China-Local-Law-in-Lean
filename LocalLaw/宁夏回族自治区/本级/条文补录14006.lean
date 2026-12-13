import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宁夏回族自治区人才市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb63824ce37a5
原文节选
第十九条（节选）　人才中介服务机构受用人单位和个人的委托，可以开展代理招聘人才、员工管理、薪酬设计等服务项目（以下简称委托代理）。
同一记录可选事项核对
-/
def check_16809ba9a83b_19 : Rule :=
  ⟨"人才中介服务机构受用人单位和个人的委托，可以", true, .actCarryOut, "代理招聘人才、员工管理、薪酬设计等服务项目（以下简称委托代理）"⟩
theorem rule_16809ba9a83b_19 (e : Evidence) :
    review check_16809ba9a83b_19 e = .matched ↔ backed check_16809ba9a83b_19 e :=
  matched_iff check_16809ba9a83b_19 e
example : tests check_16809ba9a83b_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十六条（节选）　代表团提出的建议、批评和意见，应当答复相关设区的市人大常委会。
同一记录办理事项核对
-/
def check_8ced354526ef_26 : Rule :=
  ⟨"代表团提出的建议、批评和意见，应当", false, .actAnswer, "相关设区的市人大常委会"⟩
theorem rule_8ced354526ef_26 (e : Evidence) :
    review check_8ced354526ef_26 e = .matched ↔ backed check_8ced354526ef_26 e :=
  matched_iff check_8ced354526ef_26 e
example : tests check_8ced354526ef_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十七条（节选）　由常务委员会任命和通过的国家机关工作人员，就职时应当公开进行宪法宣誓。
同一记录办理事项核对
-/
def check_68a99bfa92ab_37 : Rule :=
  ⟨"由常务委员会任命和通过的国家机关工作人员，就职时应当", false, .actDisclose, "进行宪法宣誓"⟩
theorem rule_68a99bfa92ab_37 (e : Evidence) :
    review check_68a99bfa92ab_37 e = .matched ↔ backed check_68a99bfa92ab_37 e :=
  matched_iff check_68a99bfa92ab_37 e
example : tests check_68a99bfa92ab_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十二条（节选）　董事会中没有职工代表的，董事会研究决定有关职工劳动报酬、劳动安全卫生和保险福利等涉及职工切身利益的事项，应当征求工会意见，
同一记录办理事项核对
-/
def check_aa984d44aca1_32 : Rule :=
  ⟨"董事会中没有职工代表的，董事会研究决定有关职工劳动报酬、劳动安全卫生和保险福利等涉及职工切身利益的事项，应当", false, .actSeek, "工会意见"⟩
theorem rule_aa984d44aca1_32 (e : Evidence) :
    review check_aa984d44aca1_32 e = .matched ↔ backed check_aa984d44aca1_32 e :=
  matched_iff check_aa984d44aca1_32 e
example : tests check_aa984d44aca1_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区发展中医条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
原文节选
第二十六条（节选）　县级以上人民政府应当制定优惠政策，
同一记录办理事项核对
-/
def check_b10012f1c9bd_26 : Rule :=
  ⟨"县级以上人民政府应当", false, .actMake, "优惠政策"⟩
theorem rule_b10012f1c9bd_26 (e : Evidence) :
    review check_b10012f1c9bd_26 e = .matched ↔ backed check_b10012f1c9bd_26 e :=
  matched_iff check_b10012f1c9bd_26 e
example : tests check_b10012f1c9bd_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259ae70be
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当组织推进小流域综合治理、坡耕地综合整治、淤地坝建设、黄土高原塬面治理、适地植被建设等水土保持重点工程，
同一记录办理事项核对
-/
def check_3d1da0e2e8d2_15 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", false, .actOrganize, "推进小流域综合治理、坡耕地综合整治、淤地坝建设、黄土高原塬面治理、适地植被建设等水土保持重点工程"⟩
theorem rule_3d1da0e2e8d2_15 (e : Evidence) :
    review check_3d1da0e2e8d2_15 e = .matched ↔ backed check_3d1da0e2e8d2_15 e :=
  matched_iff check_3d1da0e2e8d2_15 e
example : tests check_3d1da0e2e8d2_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十六条（节选）　在紧急抗旱期，县级以上人民政府可以采取限制工业、服务业用水，
同一记录可选事项核对
-/
def check_d4cfe08f06ad_26 : Rule :=
  ⟨"在紧急抗旱期，县级以上人民政府可以", true, .actTake, "限制工业、服务业用水"⟩
theorem rule_d4cfe08f06ad_26 (e : Evidence) :
    review check_d4cfe08f06ad_26 e = .matched ↔ backed check_d4cfe08f06ad_26 e :=
  matched_iff check_d4cfe08f06ad_26 e
example : tests check_d4cfe08f06ad_26 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第九条（节选）　县级以上人民政府应当组织气象主管机构和其他有关部门，
同一记录办理事项核对
-/
def check_3041c040a94d_9 : Rule :=
  ⟨"县级以上人民政府应当", false, .actOrganize, "气象主管机构和其他有关部门"⟩
theorem rule_3041c040a94d_9 (e : Evidence) :
    review check_3041c040a94d_9 e = .matched ↔ backed check_3041c040a94d_9 e :=
  matched_iff check_3041c040a94d_9 e
example : tests check_3041c040a94d_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第二十七条（节选）　县级以上人民政府应当采取政策扶持、资金补助、示范奖励等措施，
同一记录办理事项核对
-/
def check_5481e0afd7a1_27 : Rule :=
  ⟨"县级以上人民政府应当", false, .actTake, "政策扶持、资金补助、示范奖励等措施"⟩
theorem rule_5481e0afd7a1_27 (e : Evidence) :
    review check_5481e0afd7a1_27 e = .matched ↔ backed check_5481e0afd7a1_27 e :=
  matched_iff check_5481e0afd7a1_27 e
example : tests check_5481e0afd7a1_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十二条（节选）　县级以上人民政府及其负有知识产权管理职责的部门应当健全知识产权执法机制，
同一记录办理事项核对
-/
def check_34823ee79c50_12 : Rule :=
  ⟨"县级以上人民政府及其负有知识产权管理职责的部门应当", false, .actStrengthen, "知识产权执法机制"⟩
theorem rule_34823ee79c50_12 (e : Evidence) :
    review check_34823ee79c50_12 e = .matched ↔ backed check_34823ee79c50_12 e :=
  matched_iff check_34823ee79c50_12 e
example : tests check_34823ee79c50_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
