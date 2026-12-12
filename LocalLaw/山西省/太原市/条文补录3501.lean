import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《太原市关于集会游行示威的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287832ad3608
原文节选
第二十五条（节选）　外国人未经主管机关批准不得参加本市公民举行的集会、游行、示威，
未办手续禁止分支
-/
def check_833d1365f39a_25 : Rule := ⟨"外国人", .prohibition, "主管机关批准", .approval, "参加本市公民举行的集会、游行、示威"⟩
theorem rule_833d1365f39a_25 (e : Evidence) :
    review check_833d1365f39a_25 e = .satisfied ↔ completed check_833d1365f39a_25 e :=
  completed_iff check_833d1365f39a_25 e
example : tests check_833d1365f39a_25 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十九条（节选）　在城市公共供水区域内，未经批准不得擅自建设供水水源工程；
未办手续禁止分支
-/
def check_ab59f7882512_19 : Rule := ⟨"在城市公共供水区域内，", .prohibition, "批准", .approval, "擅自建设供水水源工程"⟩
theorem rule_ab59f7882512_19 (e : Evidence) :
    review check_ab59f7882512_19 e = .satisfied ↔ completed check_ab59f7882512_19 e :=
  completed_iff check_ab59f7882512_19 e
example : tests check_ab59f7882512_19 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第十一条（节选）　热源、热网管道等供热设施的改拆、移动，应当经供热行政主管部门批准。
必经手续要求
-/
def check_0d7fe684ef23_11 : Rule := ⟨"热源、热网管道等供热设施的改拆、移动，", .duty, "供热行政主管部门批准", .approval, ""⟩
theorem rule_0d7fe684ef23_11 (e : Evidence) :
    review check_0d7fe684ef23_11 e = .satisfied ↔ completed check_0d7fe684ef23_11 e :=
  completed_iff check_0d7fe684ef23_11 e
example : tests check_0d7fe684ef23_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第三十五条（节选）　已抵押的在建工程预售时，须经抵押权人同意，
必经手续要求
-/
def check_e25811167d23_35 : Rule := ⟨"已抵押的在建工程预售时，", .duty, "抵押权人同意", .consent, ""⟩
theorem rule_e25811167d23_35 (e : Evidence) :
    review check_e25811167d23_35 e = .satisfied ↔ completed check_e25811167d23_35 e :=
  completed_iff check_e25811167d23_35 e
example : tests check_e25811167d23_35 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二十九条（节选）　公共绿地、生产绿地、防护绿地、专用绿地、基本农田保护区用地、公共活动场地、水源地、对外交通用地、市政公用设施用地、卫生机构用地、体育场地、学校用地等现有和规划的专用土地，未经批准不得擅自改变用途。
未办手续禁止分支
-/
def check_177735afc76c_29 : Rule := ⟨"公共绿地、生产绿地、防护绿地、专用绿地、基本农田保护区用地、公共活动场地、水源地、对外交通用地、市政公用设施用地、卫生机构用地、体育场地、学校用地等现有和规划的专用土地，", .prohibition, "批准", .approval, "擅自改变用途"⟩
theorem rule_177735afc76c_29 (e : Evidence) :
    review check_177735afc76c_29 e = .satisfied ↔ completed check_177735afc76c_29 e :=
  completed_iff check_177735afc76c_29 e
example : tests check_177735afc76c_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十四条（节选）　桥梁及其附属设施的各部位，未经市城市道路主管部门同意，不得随意改变或者拆除。
未办手续禁止分支
-/
def check_4875b17260ec_24 : Rule := ⟨"桥梁及其附属设施的各部位，", .prohibition, "市城市道路主管部门同意", .consent, "随意改变或者拆除"⟩
theorem rule_4875b17260ec_24 (e : Evidence) :
    review check_4875b17260ec_24 e = .satisfied ↔ completed check_4875b17260ec_24 e :=
  completed_iff check_4875b17260ec_24 e
example : tests check_4875b17260ec_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二十条（节选）　在建筑物、构筑物、设施上张挂宣传条幅等，应当经市容环境卫生主管部门批准。
必经手续要求
-/
def check_978e1ca95937_20 : Rule := ⟨"在建筑物、构筑物、设施上张挂宣传条幅等，", .duty, "市容环境卫生主管部门批准", .approval, ""⟩
theorem rule_978e1ca95937_20 (e : Evidence) :
    review check_978e1ca95937_20 e = .satisfied ↔ completed check_978e1ca95937_20 e :=
  completed_iff check_978e1ca95937_20 e
example : tests check_978e1ca95937_20 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第十六条（节选）　举办大型文化、体育、公益活动或者举行各类商品交易会、展销会等活动，需设置临时性户外广告设施阵地的，应当经规划行政部门批准，
必经手续要求
-/
def check_ade98f2ce3fb_16 : Rule := ⟨"举办大型文化、体育、公益活动或者举行各类商品交易会、展销会等活动，需设置临时性户外广告设施阵地的，", .duty, "规划行政部门批准", .approval, ""⟩
theorem rule_ade98f2ce3fb_16 (e : Evidence) :
    review check_ade98f2ce3fb_16 e = .satisfied ↔ completed check_ade98f2ce3fb_16 e :=
  completed_iff check_ade98f2ce3fb_16 e
example : tests check_ade98f2ce3fb_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十一条（节选）　使用其他车辆运送的，须经民政主管部门批准。
必经手续要求
-/
def check_da2ff37411b1_11 : Rule := ⟨"使用其他车辆运送的，", .duty, "民政主管部门批准", .approval, ""⟩
theorem rule_da2ff37411b1_11 (e : Evidence) :
    review check_da2ff37411b1_11 e = .satisfied ↔ completed check_da2ff37411b1_11 e :=
  completed_iff check_da2ff37411b1_11 e
example : tests check_da2ff37411b1_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十四条（节选）　老年福利设施、老年服务设施和活动场所，未经市、县(市、区)人民政府批准不得改作他用。
未办手续禁止分支
-/
def check_8a3ff8ccc4bd_24 : Rule := ⟨"老年福利设施、老年服务设施和活动场所，", .prohibition, "市、县(市、区)人民政府批准", .approval, "改作他用"⟩
theorem rule_8a3ff8ccc4bd_24 (e : Evidence) :
    review check_8a3ff8ccc4bd_24 e = .satisfied ↔ completed check_8a3ff8ccc4bd_24 e :=
  completed_iff check_8a3ff8ccc4bd_24 e
example : tests check_8a3ff8ccc4bd_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
