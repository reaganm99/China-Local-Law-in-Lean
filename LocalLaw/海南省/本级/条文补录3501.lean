import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第十四条（节选）　以县级以上行政区域名称冠名的地方综合年鉴经同级人民政府或其指定部门批准后，方可以公开出版。
事前手续条件分支
-/
def check_2cb58eb95cb1_14 : Rule := ⟨"以县级以上行政区域名称冠名的地方综合年鉴", .prerequisite, "同级人民政府或其指定部门批准", .approval, "以公开出版"⟩
theorem rule_2cb58eb95cb1_14 (e : Evidence) :
    review check_2cb58eb95cb1_14 e = .satisfied ↔ completed check_2cb58eb95cb1_14 e :=
  completed_iff check_2cb58eb95cb1_14 e
example : tests check_2cb58eb95cb1_14 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《海南省宗教事务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185098c16b37db2
原文节选
第十一条（节选）　宗教团体、宗教院校、寺观教堂编印宗教内部资料性出版物或者印制其他宗教用品，应当经省宗教事务部门批准，
必经手续要求
-/
def check_01f12d90b26e_11 : Rule := ⟨"宗教团体、宗教院校、寺观教堂编印宗教内部资料性出版物或者印制其他宗教用品，", .duty, "省宗教事务部门批准", .approval, ""⟩
theorem rule_01f12d90b26e_11 (e : Evidence) :
    review check_01f12d90b26e_11 e = .satisfied ↔ completed check_01f12d90b26e_11 e :=
  completed_iff check_01f12d90b26e_11 e
example : tests check_01f12d90b26e_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十五条（节选）　外国人、外国渔船进入本省管辖水域进行渔业生产或者渔业资源调查活动应当经国务院有关主管部门批准。
必经手续要求
-/
def check_0e1f08581592_35 : Rule := ⟨"外国人、外国渔船进入本省管辖水域进行渔业生产或者渔业资源调查活动", .duty, "国务院有关主管部门批准", .approval, ""⟩
theorem rule_0e1f08581592_35 (e : Evidence) :
    review check_0e1f08581592_35 e = .satisfied ↔ completed check_0e1f08581592_35 e :=
  completed_iff check_0e1f08581592_35 e
example : tests check_0e1f08581592_35 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第十三条（节选）　取得无线电频率使用权的单位或者个人未经省人民政府无线电主管部门批准，不得将无线电频率使用权转让、出租、变相出租或者以入股的形式参与经营，
未办手续禁止分支
-/
def check_f42452526143_13 : Rule := ⟨"取得无线电频率使用权的单位或者个人", .prohibition, "省人民政府无线电主管部门批准", .approval, "将无线电频率使用权转让、出租、变相出租或者以入股的形式参与经营"⟩
theorem rule_f42452526143_13 (e : Evidence) :
    review check_f42452526143_13 e = .satisfied ↔ completed check_f42452526143_13 e :=
  completed_iff check_f42452526143_13 e
example : tests check_f42452526143_13 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第二十四条（节选）　邮政企业已取得的邮政设施用地，未经依法批准，不得擅自改变土地用途。
未办手续禁止分支
-/
def check_54f7ec134c97_24 : Rule := ⟨"邮政企业已取得的邮政设施用地，", .prohibition, "依法批准", .approval, "擅自改变土地用途"⟩
theorem rule_54f7ec134c97_24 (e : Evidence) :
    review check_54f7ec134c97_24 e = .satisfied ↔ completed check_54f7ec134c97_24 e :=
  completed_iff check_54f7ec134c97_24 e
example : tests check_54f7ec134c97_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第三十条（节选）　国内水路运输经营者使用国际船舶从事省内沿海水域水路运输业务，应当经省人民政府交通运输主管部门批准。
必经手续要求
-/
def check_b4a055744cc3_30 : Rule := ⟨"国内水路运输经营者使用国际船舶从事省内沿海水域水路运输业务，", .duty, "省人民政府交通运输主管部门批准", .approval, ""⟩
theorem rule_b4a055744cc3_30 (e : Evidence) :
    review check_b4a055744cc3_30 e = .satisfied ↔ completed check_b4a055744cc3_30 e :=
  completed_iff check_b4a055744cc3_30 e
example : tests check_b4a055744cc3_30 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
