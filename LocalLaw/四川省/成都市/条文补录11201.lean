import LocalLaw.RecordOrder

/- 仅核对所列前一环节结束后办理下一事项的顺序。外部先确认两段的完整主体、事项、条件及例外。
“审议后”等只查该环节已经完成。“批准后”等另需肯定结果。其他并列要求、选项和具体期限另核。
序位来自同一事项记录，不能只凭同一天推断先后。核对先后不表示已履行整条。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordOrder
open LocalLaw.Conditional (Fact)

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十一条（节选）　市辖区和市人民政府确定的特定区域的城市控制性详细规划，经市城乡规划委员会审议后，报市人民政府批准。
前一环节结束后的事项时序
-/
def check_e8fa2328d344_21 : Rule :=
  ⟨"市辖区和市人民政府确定的特定区域的城市控制性详细规划，经市城乡规划委员会审议后", .done, "，报市人民政府批准"⟩
theorem rule_e8fa2328d344_21 (e : Evidence) :
    review check_e8fa2328d344_21 e = .inOrder ↔ e.scope check_e8fa2328d344_21.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e8fa2328d344_21.before = .yes ∧ requiredOutcome check_e8fa2328d344_21 e = .yes ∧
      e.secondRecorded check_e8fa2328d344_21.next = .yes ∧ ∃ i j, e.position check_e8fa2328d344_21.before = some i ∧
        e.position check_e8fa2328d344_21.next = some j ∧ i < j :=
  order_iff check_e8fa2328d344_21 e
example : tests check_e8fa2328d344_21 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第三十四条（节选）　由国家和省有关部门批准、核准的建设项目的选址、选线方案，建设单位持法律、法规及相关文件规定的资料提交市城乡规划主管部门审查后，向省人民政府城乡规划主管部门申请核发选址意见书。
前一环节结束后的事项时序
-/
def check_e8fa2328d344_34 : Rule :=
  ⟨"由国家和省有关部门批准、核准的建设项目的选址、选线方案，建设单位持法律、法规及相关文件规定的资料提交市城乡规划主管部门审查后", .done, "，向省人民政府城乡规划主管部门申请核发选址意见书"⟩
theorem rule_e8fa2328d344_34 (e : Evidence) :
    review check_e8fa2328d344_34 e = .inOrder ↔ e.scope check_e8fa2328d344_34.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_e8fa2328d344_34.before = .yes ∧ requiredOutcome check_e8fa2328d344_34 e = .yes ∧
      e.secondRecorded check_e8fa2328d344_34.next = .yes ∧ ∃ i j, e.position check_e8fa2328d344_34.before = some i ∧
        e.position check_e8fa2328d344_34.next = some j ∧ i < j :=
  order_iff check_e8fa2328d344_34 e
example : tests check_e8fa2328d344_34 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .inOrder, .inOrder, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第五十条（节选）　本市市容和环境卫生服务性收费标准由市城市管理部门拟定，报价格主管部门批准后执行。
经准许或通过后的事项时序
-/
def check_20990d653258_50 : Rule :=
  ⟨"本市市容和环境卫生服务性收费标准由市城市管理部门拟定，报价格主管部门批准后", .positive, "执行"⟩
theorem rule_20990d653258_50 (e : Evidence) :
    review check_20990d653258_50 e = .inOrder ↔ e.scope check_20990d653258_50.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_20990d653258_50.before = .yes ∧ requiredOutcome check_20990d653258_50 e = .yes ∧
      e.secondRecorded check_20990d653258_50.next = .yes ∧ ∃ i j, e.position check_20990d653258_50.before = some i ∧
        e.position check_20990d653258_50.next = some j ∧ i < j :=
  order_iff check_20990d653258_50 e
example : tests check_20990d653258_50 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

/- 《成都市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601735155aecb1e77
原文节选
第十四条（节选）　在生产建设中发现的古文化遗址、古墓葬等地下文物需要原址保护的，由市文物主管部门报经市人民政府批准后停止该处建设。
经准许或通过后的事项时序
-/
def check_188a14e6b874_14 : Rule :=
  ⟨"在生产建设中发现的古文化遗址、古墓葬等地下文物需要原址保护的，由市文物主管部门报经市人民政府批准后", .positive, "停止该处建设"⟩
theorem rule_188a14e6b874_14 (e : Evidence) :
    review check_188a14e6b874_14 e = .inOrder ↔ e.scope check_188a14e6b874_14.before = .yes ∧ e.sameMatter = .yes ∧
      e.firstFinished check_188a14e6b874_14.before = .yes ∧ requiredOutcome check_188a14e6b874_14 e = .yes ∧
      e.secondRecorded check_188a14e6b874_14.next = .yes ∧ ∃ i j, e.position check_188a14e6b874_14.before = some i ∧
        e.position check_188a14e6b874_14.next = some j ∧ i < j :=
  order_iff check_188a14e6b874_14 e
example : tests check_188a14e6b874_14 =
    [.inOrder, .outside, .pending, .unrelated, .pending, .incomplete, .pending, .missing,
     .pending, .notAccepted, .pending, .reversed, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
