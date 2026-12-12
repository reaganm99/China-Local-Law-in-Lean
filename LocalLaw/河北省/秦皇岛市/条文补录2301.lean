import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第十一条（节选）　县（区）人民政府应当细化重点管理区和一般管理区的范围，按照城市规划和发展适时进行调整并向社会公布。
并列公开核对
-/
def check_f0827efcffa1_11 : Rule := ⟨"县（区）人民政府", "细化重点管理区和一般管理区的范围，按照城市规划和发展适时进行调整", .audience "向社会", "公布"⟩
theorem rule_f0827efcffa1_11 (e : Evidence) :
    review check_f0827efcffa1_11 e = .met ↔ fulfilled check_f0827efcffa1_11 e :=
  met_iff check_f0827efcffa1_11 e
example : tests check_f0827efcffa1_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
原文节选
第二十四条（节选）　在山海关古城开展大型户外公益活动、群众文化活动、商业活动以及影视摄制等活动，应当经有关主管部门同意，并按照国务院《大型群众性活动安全管理条例》等有关法律法规的规定办理相关手续。
并列行为核对
-/
def check_0dc296fb761a_24 : Rule := ⟨"在山海关古城开展大型户外公益活动、群众文化活动、商业活动以及影视摄制等活动，", "经有关主管部门同意", .none, "按照国务院《大型群众性活动安全管理条例》等有关法律法规的规定办理相关手续"⟩
theorem rule_0dc296fb761a_24 (e : Evidence) :
    review check_0dc296fb761a_24 e = .met ↔ fulfilled check_0dc296fb761a_24 e :=
  met_iff check_0dc296fb761a_24 e
example : tests check_0dc296fb761a_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第二十二条（节选）　城市区域内运输渣土、砂石、建筑垃圾等的车辆，应当按照规定的路线、时间行驶，采取密闭措施，并确保运输路线干净、整洁、无遗撒。
并列行为核对
-/
def check_8187ee855d7d_22 : Rule := ⟨"城市区域内运输渣土、砂石、建筑垃圾等的车辆，", "按照规定的路线、时间行驶，采取密闭措施", .none, "确保运输路线干净、整洁、无遗撒"⟩
theorem rule_8187ee855d7d_22 (e : Evidence) :
    review check_8187ee855d7d_22 e = .met ↔ fulfilled check_8187ee855d7d_22 e :=
  met_iff check_8187ee855d7d_22 e
example : tests check_8187ee855d7d_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
原文节选
第二十一条（节选）　新建景区和既有景区改建、扩建后向社会开放，应当具备国家规定的相应条件，听取旅游主管部门的意见，并按照《河北省旅游条例》的规定履行备案手续。
并列行为核对
-/
def check_c815a808ddc9_21 : Rule := ⟨"新建景区和既有景区改建、扩建后向社会开放，", "具备国家规定的相应条件，听取旅游主管部门的意见", .none, "按照《河北省旅游条例》的规定履行备案手续"⟩
theorem rule_c815a808ddc9_21 (e : Evidence) :
    review check_c815a808ddc9_21 e = .met ↔ fulfilled check_c815a808ddc9_21 e :=
  met_iff check_c815a808ddc9_21 e
example : tests check_c815a808ddc9_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
原文节选
第十二条（节选）　发改、行政审批、资源规划等主管部门，应当加强源头管控，将政府投资的海绵城市建设项目纳入年度投资计划，在建设项目立项、土地供应等环节严格落实海绵城市专项规划和海绵城市建设技术标准、规范，并将海绵城市建设控制指标纳入用地规划条件，
并列行为核对
-/
def check_0b9e448314bf_12 : Rule := ⟨"发改、行政审批、资源规划等主管部门，", "加强源头管控，将政府投资的海绵城市建设项目纳入年度投资计划，在建设项目立项、土地供应等环节严格落实海绵城市专项规划和海绵城市建设技术标准、规范", .none, "将海绵城市建设控制指标纳入用地规划条件"⟩
theorem rule_0b9e448314bf_12 (e : Evidence) :
    review check_0b9e448314bf_12 e = .met ↔ fulfilled check_0b9e448314bf_12 e :=
  met_iff check_0b9e448314bf_12 e
example : tests check_0b9e448314bf_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第三十七条（节选）　住宅物业的建设单位应当按照房地产开发与物业管理相分离的原则，通过招标投标的方式选聘物业服务企业提供前期物业管理服务，并签订前期物业服务合同；
并列行为核对
-/
def check_a896823fe225_37 : Rule := ⟨"住宅物业的建设单位", "按照房地产开发与物业管理相分离的原则，通过招标投标的方式选聘物业服务企业提供前期物业管理服务", .none, "签订前期物业服务合同"⟩
theorem rule_a896823fe225_37 (e : Evidence) :
    review check_a896823fe225_37 e = .met ↔ fulfilled check_a896823fe225_37 e :=
  met_iff check_a896823fe225_37 e
example : tests check_a896823fe225_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第四十二条（节选）　物业承接查验应当按照国家规定的程序进行，并签订物业承接查验协议，
并列行为核对
-/
def check_a896823fe225_42 : Rule := ⟨"物业承接查验", "按照国家规定的程序进行", .none, "签订物业承接查验协议"⟩
theorem rule_a896823fe225_42 (e : Evidence) :
    review check_a896823fe225_42 e = .met ↔ fulfilled check_a896823fe225_42 e :=
  met_iff check_a896823fe225_42 e
example : tests check_a896823fe225_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
原文节选
第五十八条（节选）　场地占用费的收取和使用情况应当单独设账并向业主公布。
并列行为核对
-/
def check_a896823fe225_58 : Rule := ⟨"场地占用费的收取和使用情况", "单独设账", .none, "向业主公布"⟩
theorem rule_a896823fe225_58 (e : Evidence) :
    review check_a896823fe225_58 e = .met ↔ fulfilled check_a896823fe225_58 e :=
  met_iff check_a896823fe225_58 e
example : tests check_a896823fe225_58 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
原文节选
第八条（节选）　餐厨废弃物处理费应当在城乡生活垃圾处理费中列支，不足部分由当地人民政府适当补贴，并组织制定统筹解决措施。
并列行为核对
-/
def check_20ee58507ca0_8 : Rule := ⟨"餐厨废弃物处理费", "在城乡生活垃圾处理费中列支，不足部分由当地人民政府适当补贴", .none, "组织制定统筹解决措施"⟩
theorem rule_20ee58507ca0_8 (e : Evidence) :
    review check_20ee58507ca0_8 e = .met ↔ fulfilled check_20ee58507ca0_8 e :=
  met_iff check_20ee58507ca0_8 e
example : tests check_20ee58507ca0_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
