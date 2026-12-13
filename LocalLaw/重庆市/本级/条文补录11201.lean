import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十七条（节选）　以划拨方式供应国有建设用地的，规划自然资源主管部门拟订供地方案，报本级人民政府批准后，核发国有建设用地划拨决定书。
经准许或通过后的事项时序
-/
def check_22e4e7aa1373_47 : Rule :=
  ⟨"以划拨方式供应国有建设用地的，规划自然资源主管部门拟订供地方案，报本级人民政府批准后", .positive, "，核发国有建设用地划拨决定书"⟩
theorem rule_22e4e7aa1373_47 (e : Evidence) :
    review check_22e4e7aa1373_47 e = .inOrder ↔ e.scope check_22e4e7aa1373_47.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_22e4e7aa1373_47.before = .yes ∧ requiredOutcome check_22e4e7aa1373_47 e = .yes ∧
      e.secondRecorded check_22e4e7aa1373_47.next = .yes ∧ ∃ i j, e.position check_22e4e7aa1373_47.before = some i ∧
        e.position check_22e4e7aa1373_47.next = some j ∧ i < j :=
  order_iff check_22e4e7aa1373_47 e
example : tests check_22e4e7aa1373_47 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第六十四条（节选）　法规解释草案，由市人民代表大会常务委员会法制工作机构研究拟订，提请法制委员会审议后由主任会议决定提请市人民代表大会常务委员会会议审议。
前一环节结束后的事项时序
-/
def check_6e1533977beb_64 : Rule :=
  ⟨"法规解释草案，由市人民代表大会常务委员会法制工作机构研究拟订，提请法制委员会审议后", .done, "由主任会议决定提请市人民代表大会常务委员会会议审议"⟩
theorem rule_6e1533977beb_64 (e : Evidence) :
    review check_6e1533977beb_64 e = .inOrder ↔ e.scope check_6e1533977beb_64.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6e1533977beb_64.before = .yes ∧ requiredOutcome check_6e1533977beb_64 e = .yes ∧
      e.secondRecorded check_6e1533977beb_64.next = .yes ∧ ∃ i j, e.position check_6e1533977beb_64.before = some i ∧
        e.position check_6e1533977beb_64.next = some j ∧ i < j :=
  order_iff check_6e1533977beb_64 e
example : tests check_6e1533977beb_64 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第二十五条（节选）　商品房项目竣工验收合格，并依法办理建设工程竣工验收备案后方能交付使用。
前一环节结束后的事项时序
-/
def check_5ac1555f3637_25 : Rule :=
  ⟨"商品房项目竣工验收合格，并依法办理建设工程竣工验收备案后", .done, "方能交付使用"⟩
theorem rule_5ac1555f3637_25 (e : Evidence) :
    review check_5ac1555f3637_25 e = .inOrder ↔ e.scope check_5ac1555f3637_25.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_5ac1555f3637_25.before = .yes ∧ requiredOutcome check_5ac1555f3637_25 e = .yes ∧
      e.secondRecorded check_5ac1555f3637_25.next = .yes ∧ ∃ i j, e.position check_5ac1555f3637_25.before = some i ∧
        e.position check_5ac1555f3637_25.next = some j ∧ i < j :=
  order_iff check_5ac1555f3637_25 e
example : tests check_5ac1555f3637_25 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第三十八条（节选）　市基层法律服务工作者协会章程由全市会员代表大会制定和修改，经市司法行政部门审查同意后报市社会团体登记管理机关核准。
经准许或通过后的事项时序
-/
def check_6ddbca4bca15_38 : Rule :=
  ⟨"市基层法律服务工作者协会章程由全市会员代表大会制定和修改，经市司法行政部门审查同意后", .positive, "报市社会团体登记管理机关核准"⟩
theorem rule_6ddbca4bca15_38 (e : Evidence) :
    review check_6ddbca4bca15_38 e = .inOrder ↔ e.scope check_6ddbca4bca15_38.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_6ddbca4bca15_38.before = .yes ∧ requiredOutcome check_6ddbca4bca15_38 e = .yes ∧
      e.secondRecorded check_6ddbca4bca15_38.next = .yes ∧ ∃ i j, e.position check_6ddbca4bca15_38.before = some i ∧
        e.position check_6ddbca4bca15_38.next = some j ∧ i < j :=
  order_iff check_6ddbca4bca15_38 e
example : tests check_6ddbca4bca15_38 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第四十三条（节选）　设置、使用地面民用航空无线电台（站），应当经民用航空管理部门审核后，按照国家无线电管理有关规定办理审批手续，领取无线电台执照。
前一环节结束后的事项时序
-/
def check_aeaff8dfa986_43 : Rule :=
  ⟨"设置、使用地面民用航空无线电台（站），应当经民用航空管理部门审核后", .done, "，按照国家无线电管理有关规定办理审批手续，领取无线电台执照"⟩
theorem rule_aeaff8dfa986_43 (e : Evidence) :
    review check_aeaff8dfa986_43 e = .inOrder ↔ e.scope check_aeaff8dfa986_43.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_aeaff8dfa986_43.before = .yes ∧ requiredOutcome check_aeaff8dfa986_43 e = .yes ∧
      e.secondRecorded check_aeaff8dfa986_43.next = .yes ∧ ∃ i j, e.position check_aeaff8dfa986_43.before = some i ∧
        e.position check_aeaff8dfa986_43.next = some j ∧ i < j :=
  order_iff check_aeaff8dfa986_43 e
example : tests check_aeaff8dfa986_43 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第七条（节选）　科学技术工作者依法组建学会，向同级科协申请，经科协资格审查同意后，向社团登记管理机关申请登记。
经准许或通过后的事项时序
-/
def check_0f5af2aa51fa_7 : Rule :=
  ⟨"科学技术工作者依法组建学会，向同级科协申请，经科协资格审查同意后", .positive, "，向社团登记管理机关申请登记"⟩
theorem rule_0f5af2aa51fa_7 (e : Evidence) :
    review check_0f5af2aa51fa_7 e = .inOrder ↔ e.scope check_0f5af2aa51fa_7.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_0f5af2aa51fa_7.before = .yes ∧ requiredOutcome check_0f5af2aa51fa_7 e = .yes ∧
      e.secondRecorded check_0f5af2aa51fa_7.next = .yes ∧ ∃ i j, e.position check_0f5af2aa51fa_7.before = some i ∧
        e.position check_0f5af2aa51fa_7.next = some j ∧ i < j :=
  order_iff check_0f5af2aa51fa_7 e
example : tests check_0f5af2aa51fa_7 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第十五条（节选）　新建、扩建蚕种场和蚕种冷库，须报市蚕种管理机构审查，经市蚕种行政主管部门批准后方可申办建设立项手续。
经准许或通过后的事项时序
-/
def check_bc4b0a915e8e_15 : Rule :=
  ⟨"新建、扩建蚕种场和蚕种冷库，须报市蚕种管理机构审查，经市蚕种行政主管部门批准后", .positive, "方可申办建设立项手续"⟩
theorem rule_bc4b0a915e8e_15 (e : Evidence) :
    review check_bc4b0a915e8e_15 e = .inOrder ↔ e.scope check_bc4b0a915e8e_15.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_bc4b0a915e8e_15.before = .yes ∧ requiredOutcome check_bc4b0a915e8e_15 e = .yes ∧
      e.secondRecorded check_bc4b0a915e8e_15.next = .yes ∧ ∃ i j, e.position check_bc4b0a915e8e_15.before = some i ∧
        e.position check_bc4b0a915e8e_15.next = some j ∧ i < j :=
  order_iff check_bc4b0a915e8e_15 e
example : tests check_bc4b0a915e8e_15 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第九条（节选）　区县（自治县）总体规划由区县（自治县）林业主管部门依据市总体规划编制，经区县（自治县）人民政府同意后，报市林业主管部门审批。
经准许或通过后的事项时序
-/
def check_57f5748c07d4_9 : Rule :=
  ⟨"区县（自治县）总体规划由区县（自治县）林业主管部门依据市总体规划编制，经区县（自治县）人民政府同意后", .positive, "，报市林业主管部门审批"⟩
theorem rule_57f5748c07d4_9 (e : Evidence) :
    review check_57f5748c07d4_9 e = .inOrder ↔ e.scope check_57f5748c07d4_9.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_57f5748c07d4_9.before = .yes ∧ requiredOutcome check_57f5748c07d4_9 e = .yes ∧
      e.secondRecorded check_57f5748c07d4_9.next = .yes ∧ ∃ i j, e.position check_57f5748c07d4_9.before = some i ∧
        e.position check_57f5748c07d4_9.next = some j ∧ i < j :=
  order_iff check_57f5748c07d4_9 e
example : tests check_57f5748c07d4_9 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
