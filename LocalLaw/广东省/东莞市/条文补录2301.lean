import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第四条（节选）　市人民政府、镇人民政府（街道办事处）应当加强对养犬管理工作的组织领导，建立养犬管理工作协调机制，并将养犬管理工作所需经费列入同级财政预算。
并列行为核对
-/
def check_f7977615917f_4 : Rule := ⟨"市人民政府、镇人民政府（街道办事处）", "加强对养犬管理工作的组织领导，建立养犬管理工作协调机制", .none, "将养犬管理工作所需经费列入同级财政预算"⟩
theorem rule_f7977615917f_4 (e : Evidence) :
    review check_f7977615917f_4 e = .met ↔ fulfilled check_f7977615917f_4 e :=
  met_iff check_f7977615917f_4 e
example : tests check_f7977615917f_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二十八条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_77da23ff9927_28 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_77da23ff9927_28 (e : Evidence) :
    review check_77da23ff9927_28 e = .met ↔ fulfilled check_77da23ff9927_28 e :=
  met_iff check_77da23ff9927_28 e
example : tests check_77da23ff9927_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第九条（节选）　户外广告设施和招牌设置技术规范应当对户外广告设施和招牌的位置、形式、材质、尺寸及照明等设置要素进行规范，并对户外广告设施和招牌的设计、施工、验收、维护提出具体管理要求。
并列行为核对
-/
def check_4e484efeb2e1_9 : Rule := ⟨"户外广告设施和招牌设置技术规范", "对户外广告设施和招牌的位置、形式、材质、尺寸及照明等设置要素进行规范", .none, "对户外广告设施和招牌的设计、施工、验收、维护提出具体管理要求"⟩
theorem rule_4e484efeb2e1_9 (e : Evidence) :
    review check_4e484efeb2e1_9 e = .met ↔ fulfilled check_4e484efeb2e1_9 e :=
  met_iff check_4e484efeb2e1_9 e
example : tests check_4e484efeb2e1_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东莞市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e948bed422b30
原文节选
第二十七条（节选）　电动自行车上道路行驶，车辆的制动器、车铃、夜间反光装置等应当保持性能良好，并在指定位置悬挂号牌。
并列行为核对
-/
def check_005da758baf8_27 : Rule := ⟨"电动自行车上道路行驶，车辆的制动器、车铃、夜间反光装置等", "保持性能良好", .none, "在指定位置悬挂号牌"⟩
theorem rule_005da758baf8_27 (e : Evidence) :
    review check_005da758baf8_27 e = .met ↔ fulfilled check_005da758baf8_27 e :=
  met_iff check_005da758baf8_27 e
example : tests check_005da758baf8_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《东莞市茅洲河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7660fc980018
原文节选
第十七条（节选）　市人民政府有关部门、长安镇和黄江镇人民政府对深圳市人民政府有关部门、相关区人民政府书面提出的协助执法请求，应当依法及时办理并书面告知办理结果。
并列方式核对
-/
def check_5f2ea196e95c_17 : Rule := ⟨"市人民政府有关部门、长安镇和黄江镇人民政府对深圳市人民政府有关部门、相关区人民政府书面提出的协助执法请求，", "依法及时办理", .form "书面", "告知办理结果"⟩
theorem rule_5f2ea196e95c_17 (e : Evidence) :
    review check_5f2ea196e95c_17 e = .met ↔ fulfilled check_5f2ea196e95c_17 e :=
  met_iff check_5f2ea196e95c_17 e
example : tests check_5f2ea196e95c_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二十一条（节选）　市级非物质文化遗产代表性项目的传承基地应当制定传承计划、目标任务和传承制度，培训传承师资，开展项目的传承、推广、交流等活动，并向市文化主管部门报告项目传承情况。
并列行为核对
-/
def check_3dc571c50201_21 : Rule := ⟨"市级非物质文化遗产代表性项目的传承基地", "制定传承计划、目标任务和传承制度，培训传承师资，开展项目的传承、推广、交流等活动", .none, "向市文化主管部门报告项目传承情况"⟩
theorem rule_3dc571c50201_21 (e : Evidence) :
    review check_3dc571c50201_21 e = .met ↔ fulfilled check_3dc571c50201_21 e :=
  met_iff check_3dc571c50201_21 e
example : tests check_3dc571c50201_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
