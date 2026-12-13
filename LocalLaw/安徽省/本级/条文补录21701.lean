import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第四条（节选）　专题询问的议题应当围绕关系全省改革发展稳定大局、群众切身利益、社会普遍关注的重大问题，由主任会议结合常务委员会会议审议的议题或者根据实际需要确定。
局部规范明示行为与前置范围
-/
def check_02df75c25954_4 : Rule :=
  ⟨"专题询问的议题", "本分句依上下文确定的适用主体", "", "围绕关系全省改革发展稳定大局、群众切身利益、社会普遍关注的重大问题", .duty⟩
theorem rule_02df75c25954_4 (e : Evidence) :
    review check_02df75c25954_4 e = outcome check_02df75c25954_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_02df75c25954_4.context = .yes ∧ e.party check_02df75c25954_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_02df75c25954_4.action = .yes ∧ qualification check_02df75c25954_4 e = .yes :=
  review_iff check_02df75c25954_4 e
example : tests check_02df75c25954_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第三十一条（节选）　房屋租赁，当事人双方应自租赁合同签订之日起３０日内持房地产权证书、当事人身份证明和租赁合同等文件到市、县负责房地产交易的管理部门办理登记备案手续。
局部规范明示行为与前置范围
-/
def check_3134aba95732_31 : Rule :=
  ⟨"房屋租赁，当事人双方", "本分句依上下文确定的适用主体", "", "自租赁合同签订之日起３０日内持房地产权证书、当事人身份证明和租赁合同等文件到市、县负责房地产交易的管理部门办理登记备案手续", .duty⟩
theorem rule_3134aba95732_31 (e : Evidence) :
    review check_3134aba95732_31 e = outcome check_3134aba95732_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3134aba95732_31.context = .yes ∧ e.party check_3134aba95732_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3134aba95732_31.action = .yes ∧ qualification check_3134aba95732_31 e = .yes :=
  review_iff check_3134aba95732_31 e
example : tests check_3134aba95732_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十条（节选）　决定不起诉、附条件不起诉、免予刑事处罚、刑满释放和接受社区矫正的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等权利，任何单位和个人不得歧视。
局部禁止事项与适用对象
-/
def check_fc1e13203ac4_20 : Rule :=
  ⟨"决定不起诉、附条件不起诉、免予刑事处罚、刑满释放和接受社区矫正的未成年人，在复学、升学、就业等方面依法享有与其他未成年人同等权利", "任何单位和个人", "", "歧视", .ban⟩
theorem rule_fc1e13203ac4_20 (e : Evidence) :
    review check_fc1e13203ac4_20 e = outcome check_fc1e13203ac4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc1e13203ac4_20.context = .yes ∧ e.party check_fc1e13203ac4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc1e13203ac4_20.action = .yes ∧ qualification check_fc1e13203ac4_20 e = .yes :=
  review_iff check_fc1e13203ac4_20 e
example : tests check_fc1e13203ac4_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百一十一条（节选）　县级以上人民政府物业管理主管部门和其他有关部门、街道办事处（乡镇人民政府）应当将物业服务企业、物业服务质量评估机构及其从业人员、业主委员会成员违反法律、行政法规及本条例规定的行为及其行政处罚信息记入信用信息记录，依照法律、行政法规的规定予以公示，实施失信联合惩戒。
局部规范明示行为与前置范围
-/
def check_4e5abe519af4_111 : Rule :=
  ⟨"县级以上人民政府物业管理主管部门和其他有关部门、街道办事处（乡镇人民政府）", "本分句依上下文确定的适用主体", "", "将物业服务企业、物业服务质量评估机构及其从业人员、业主委员会成员违反法律、行政法规及本条例规定的行为及其行政处罚信息记入信用信息记录，依照法律、行政法规的规定予以公示，实施失信联合惩戒", .duty⟩
theorem rule_4e5abe519af4_111 (e : Evidence) :
    review check_4e5abe519af4_111 e = outcome check_4e5abe519af4_111.mode true ↔ e.sameEvent = true ∧
    e.applies check_4e5abe519af4_111.context = .yes ∧ e.party check_4e5abe519af4_111.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4e5abe519af4_111.action = .yes ∧ qualification check_4e5abe519af4_111 e = .yes :=
  review_iff check_4e5abe519af4_111 e
example : tests check_4e5abe519af4_111 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
