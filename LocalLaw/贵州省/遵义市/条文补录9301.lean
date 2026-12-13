import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四条（节选）　市人民代表大会及其常务委员会可以就涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：（一）为执行法律、行政法规和省地方性法规，需要作出具体规定的；（二）法律、行政法规规定由地方制定的；（三）属于本市范围内地方性事务需要制定的。
按项核对地方立法事项
-/
def check_125278d274f5_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以就涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和省地方性法规，需要作出具体规定的", "法律、行政法规规定由地方制定的", "属于本市范围内地方性事务需要制定的"]⟩
theorem rule_125278d274f5_4 (i : Nat) (e : Evidence) :
    review check_125278d274f5_4 i e = positive check_125278d274f5_4.mode ↔
    e.scope check_125278d274f5_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_125278d274f5_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_125278d274f5_4 i e
example : tests check_125278d274f5_4 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第十二条（节选）　城市规划和建设，应当按照下列规定留足绿化用地：（一）城市应当科学设置公园绿地，完善公园绿地体系，公园绿化活动场地服务半径覆盖率不低于85%，人均公园绿地面积不低于12平方米；（二）城市更新应当合理安排城市绿地，因地制宜建设街头绿地、游园、小微花园等。
按项核对办理要求
-/
def check_1ee5a8e4eebe_12 : Rule :=
  ⟨"城市规划和建设，应当按照下列规定留足绿化用地：", .duty, ["城市应当科学设置公园绿地，完善公园绿地体系，公园绿化活动场地服务半径覆盖率不低于85%，人均公园绿地面积不低于12平方米", "城市更新应当合理安排城市绿地，因地制宜建设街头绿地、游园、小微花园等"]⟩
theorem rule_1ee5a8e4eebe_12 (i : Nat) (e : Evidence) :
    review check_1ee5a8e4eebe_12 i e = positive check_1ee5a8e4eebe_12.mode ↔
    e.scope check_1ee5a8e4eebe_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ee5a8e4eebe_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1ee5a8e4eebe_12 i e
example : tests check_1ee5a8e4eebe_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第五条（节选）　海龙屯保护经费按照下列方式筹措：（一）国家、省专项补助经费；（二）市、汇川区人民政府财政预算经费；（三）展示利用收入和其他事业性收入；（四）社会捐赠；（五）其他合法收入。
按项核对办理规定
-/
def check_8fba0bbacc4f_5 : Rule :=
  ⟨"海龙屯保护经费按照下列方式筹措：", .standard, ["国家、省专项补助经费", "市、汇川区人民政府财政预算经费", "展示利用收入和其他事业性收入", "社会捐赠", "其他合法收入"]⟩
theorem rule_8fba0bbacc4f_5 (i : Nat) (e : Evidence) :
    review check_8fba0bbacc4f_5 i e = positive check_8fba0bbacc4f_5.mode ↔
    e.scope check_8fba0bbacc4f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8fba0bbacc4f_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8fba0bbacc4f_5 i e
example : tests check_8fba0bbacc4f_5 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十一条（节选）　对本市红色文化遗存按照下列规定实施分类管理：（一）属于不可移动红色文化遗存，县级人民政府应当加强管理，根据保护需要以及周围环境的历史和现实情况，合理划定必要的保护区域，设置包含保护名称、史实介绍、设置机关、设置日期等内容的保护标识，建立记录档案，并明确保护责任人；（二）属于可移动红色文化遗存，县级文化和旅游（文物）部门、保护责任人应当按照国家和省的有关规定妥善保管。
按项核对办理规定
-/
def check_450d4ff73c7e_11 : Rule :=
  ⟨"对本市红色文化遗存按照下列规定实施分类管理：", .standard, ["属于不可移动红色文化遗存，县级人民政府应当加强管理，根据保护需要以及周围环境的历史和现实情况，合理划定必要的保护区域，设置包含保护名称、史实介绍、设置机关、设置日期等内容的保护标识，建立记录档案，并明确保护责任人", "属于可移动红色文化遗存，县级文化和旅游（文物）部门、保护责任人应当按照国家和省的有关规定妥善保管"]⟩
theorem rule_450d4ff73c7e_11 (i : Nat) (e : Evidence) :
    review check_450d4ff73c7e_11 i e = positive check_450d4ff73c7e_11.mode ↔
    e.scope check_450d4ff73c7e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_450d4ff73c7e_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_450d4ff73c7e_11 i e
example : tests check_450d4ff73c7e_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第二十一条（节选）　自然资源主管部门和乡镇人民政府在查处违法建设时，应当对违法建设的下列情形进行区分或者认定，根据区分或者认定的结果，适用相对应的程序和措施：（一）属于正在进行的违法建设或者已经建成的违法建（构）筑物或者超过规划许可期限未拆除的临时建（构）筑物；（二）违法建设是否属于尚可采取改正措施消除对规划实施影响的情形；（三）尚可采取改正措施消除对规划实施影响的违法建设，属于可以补办规划许可的情形或者属于应当改正未按照规划许可规定建设部分的情形；（四）无法采取改正措施消除对规划实施影响的违法建（构）筑物，属于能够拆除的或者属于不能拆除的；（五）违法建设当事人被责令停止建设后，停止了建设或者拒不停止建设；（六）违法建（构）筑物在被责令限期拆除后，按期自行拆除或者逾期未拆除。
按项核对办理要求
-/
def check_a47651b214d0_21 : Rule :=
  ⟨"自然资源主管部门和乡镇人民政府在查处违法建设时，应当对违法建设的下列情形进行区分或者认定，根据区分或者认定的结果，适用相对应的程序和措施：", .duty, ["属于正在进行的违法建设或者已经建成的违法建（构）筑物或者超过规划许可期限未拆除的临时建（构）筑物", "违法建设是否属于尚可采取改正措施消除对规划实施影响的情形", "尚可采取改正措施消除对规划实施影响的违法建设，属于可以补办规划许可的情形或者属于应当改正未按照规划许可规定建设部分的情形", "无法采取改正措施消除对规划实施影响的违法建（构）筑物，属于能够拆除的或者属于不能拆除的", "违法建设当事人被责令停止建设后，停止了建设或者拒不停止建设", "违法建（构）筑物在被责令限期拆除后，按期自行拆除或者逾期未拆除"]⟩
theorem rule_a47651b214d0_21 (i : Nat) (e : Evidence) :
    review check_a47651b214d0_21 i e = positive check_a47651b214d0_21.mode ↔
    e.scope check_a47651b214d0_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a47651b214d0_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a47651b214d0_21 i e
example : tests check_a47651b214d0_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
