import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第十八条（节选）　除国家另有规定外，示范区出让国有土地使用权的各项收入，应当作为示范区基础设施建设资金实行专项管理。
另有规定例外核对
-/
def check_db4bbb9103b7_18 : Rule :=
  ⟨"除", "国家另有规定", "外，示范区出让国有土地使用权的各项收入，应当作为示范区基础设施建设资金实行专项管理", .state, [], false⟩
theorem rule_db4bbb9103b7_18 (e : Evidence) :
    review check_db4bbb9103b7_18 e = branch check_db4bbb9103b7_18 ↔ matched check_db4bbb9103b7_18 e :=
  branch_iff check_db4bbb9103b7_18 e
example : tests check_db4bbb9103b7_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第七条（节选）　土地承包经营权通过承包方式取得，但法律另有规定的除外。
另有规定例外核对
-/
def check_5f82e110aae9_7 : Rule :=
  ⟨"土地承包经营权通过承包方式取得，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_5f82e110aae9_7 (e : Evidence) :
    review check_5f82e110aae9_7 e = branch check_5f82e110aae9_7 ↔ matched check_5f82e110aae9_7 e :=
  branch_iff check_5f82e110aae9_7 e
example : tests check_5f82e110aae9_7 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d24a74d9d
原文节选
第十六条（节选）　涉农行政事业性收费标准的制定和调整，必须由省财政、价格主管部门会同省农民负担主管部门批准，法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_b9f8042eab38_16 : Rule :=
  ⟨"涉农行政事业性收费标准的制定和调整，必须由省财政、价格主管部门会同省农民负担主管部门批准，", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_b9f8042eab38_16 (e : Evidence) :
    review check_b9f8042eab38_16 e = branch check_b9f8042eab38_16 ↔ matched check_b9f8042eab38_16 e :=
  branch_iff check_b9f8042eab38_16 e
example : tests check_b9f8042eab38_16 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第三十八条（节选）　未经委托人同意，司法鉴定机构和司法鉴定人不得向其他个人或者组织提供与鉴定事项有关的信息，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_8d9affa2c75a_38 : Rule :=
  ⟨"未经委托人同意，司法鉴定机构和司法鉴定人不得向其他个人或者组织提供与鉴定事项有关的信息，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_8d9affa2c75a_38 (e : Evidence) :
    review check_8d9affa2c75a_38 e = branch check_8d9affa2c75a_38 ↔ matched check_8d9affa2c75a_38 e :=
  branch_iff check_8d9affa2c75a_38 e
example : tests check_8d9affa2c75a_38 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第十一条（节选）　市（县）域城镇体系规划由市（县）人民政府组织编制，报省人民政府审批，国家另有规定的除外。
另有规定例外核对
-/
def check_8182a9dcd187_11 : Rule :=
  ⟨"市（县）域城镇体系规划由市（县）人民政府组织编制，报省人民政府审批，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_8182a9dcd187_11 (e : Evidence) :
    review check_8182a9dcd187_11 e = branch check_8182a9dcd187_11 ↔ matched check_8182a9dcd187_11 e :=
  branch_iff check_8182a9dcd187_11 e
example : tests check_8182a9dcd187_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第十四条（节选）　法律对讨论决定村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_d83a689ed2cf_14 : Rule :=
  ⟨"", "法律对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_d83a689ed2cf_14 (e : Evidence) :
    review check_d83a689ed2cf_14 e = branch check_d83a689ed2cf_14 ↔ matched check_d83a689ed2cf_14 e :=
  branch_iff check_d83a689ed2cf_14 e
example : tests check_d83a689ed2cf_14 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第六十二条（节选）　给予罚款处罚的，罚款数额按本办法规定的标准执行，法律法规另有规定的，从其规定。
另有规定援引核对
-/
def check_c95c89e21102_62 : Rule :=
  ⟨"给予罚款处罚的，罚款数额按本办法规定的标准执行，", "法律法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_c95c89e21102_62 (e : Evidence) :
    review check_c95c89e21102_62 e = branch check_c95c89e21102_62 ↔ matched check_c95c89e21102_62 e :=
  branch_iff check_c95c89e21102_62 e
example : tests check_c95c89e21102_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ca66fa833557
原文节选
第二十条（节选）　通过共享获取公共数据能够满足履行职责需要的，公共管理和服务机构不得重复收集，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_20f8718c0a5b_20 : Rule :=
  ⟨"通过共享获取公共数据能够满足履行职责需要的，公共管理和服务机构不得重复收集，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_20f8718c0a5b_20 (e : Evidence) :
    review check_20f8718c0a5b_20 e = branch check_20f8718c0a5b_20 ↔ matched check_20f8718c0a5b_20 e :=
  branch_iff check_20f8718c0a5b_20 e
example : tests check_20f8718c0a5b_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第二十条（节选）　除法律、行政法规另有规定的外，国有和集体统一经营的森林资源流转，应当由具备国家规定相应资质的资产评估机构依法进行森林资源资产评估。
另有规定例外核对
-/
def check_e2a8a2e390c8_20 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "的外，国有和集体统一经营的森林资源流转，应当由具备国家规定相应资质的资产评估机构依法进行森林资源资产评估", .law, [.administrative], false⟩
theorem rule_e2a8a2e390c8_20 (e : Evidence) :
    review check_e2a8a2e390c8_20 e = branch check_e2a8a2e390c8_20 ↔ matched check_e2a8a2e390c8_20 e :=
  branch_iff check_e2a8a2e390c8_20 e
example : tests check_e2a8a2e390c8_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第二十二条（节选）　国家另有规定的从其规定。
另有规定援引核对
-/
def check_4eae8bf072a2_22 : Rule :=
  ⟨"", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_4eae8bf072a2_22 (e : Evidence) :
    review check_4eae8bf072a2_22 e = branch check_4eae8bf072a2_22 ↔ matched check_4eae8bf072a2_22 e :=
  branch_iff check_4eae8bf072a2_22 e
example : tests check_4eae8bf072a2_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第二十二条（节选）　对违反本条例的行为，法律法规有规定的，从其规定。
另有规定援引核对
-/
def check_218f6b4eadcd_22 : Rule :=
  ⟨"对违反本条例的行为，", "法律法规有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_218f6b4eadcd_22 (e : Evidence) :
    review check_218f6b4eadcd_22 e = branch check_218f6b4eadcd_22 ↔ matched check_218f6b4eadcd_22 e :=
  branch_iff check_218f6b4eadcd_22 e
example : tests check_218f6b4eadcd_22 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第十八条（节选）　涉及自然人的公共信用信息通过本人实名认证查询、授权查询、政务共享的方式披露，国家另有规定的除外。
另有规定例外核对
-/
def check_6b9207781be9_18 : Rule :=
  ⟨"涉及自然人的公共信用信息通过本人实名认证查询、授权查询、政务共享的方式披露，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_6b9207781be9_18 (e : Evidence) :
    review check_6b9207781be9_18 e = branch check_6b9207781be9_18 ↔ matched check_6b9207781be9_18 e :=
  branch_iff check_6b9207781be9_18 e
example : tests check_6b9207781be9_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第二十三条（节选）　国家对从事老年教育工作的教师资格等有规定的，从其规定。
另有规定援引核对
-/
def check_f8543bf344ec_23 : Rule :=
  ⟨"", "国家对从事老年教育工作的教师资格等有规定", "的，从其规定", .state, [], true⟩
theorem rule_f8543bf344ec_23 (e : Evidence) :
    review check_f8543bf344ec_23 e = branch check_f8543bf344ec_23 ↔ matched check_f8543bf344ec_23 e :=
  branch_iff check_f8543bf344ec_23 e
example : tests check_f8543bf344ec_23 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第十六条（节选）　确需新建、迁建、改扩建的，应当经核定其保护级别的县级以上人民政府退役军人工作主管部门审核，报同级人民政府批准后实施，国家另有规定的从其规定。
另有规定援引核对
-/
def check_ebb28f10c8a3_16 : Rule :=
  ⟨"确需新建、迁建、改扩建的，应当经核定其保护级别的县级以上人民政府退役军人工作主管部门审核，报同级人民政府批准后实施，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_ebb28f10c8a3_16 (e : Evidence) :
    review check_ebb28f10c8a3_16 e = branch check_ebb28f10c8a3_16 ↔ matched check_ebb28f10c8a3_16 e :=
  branch_iff check_ebb28f10c8a3_16 e
example : tests check_ebb28f10c8a3_16 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第十四条（节选）　除法律另有规定外，行政单位不得以任何形式将国有资产用于对外投资、对外担保或者设立营利性组织。
另有规定例外核对
-/
def check_c95021a4b8fc_14 : Rule :=
  ⟨"除", "法律另有规定", "外，行政单位不得以任何形式将国有资产用于对外投资、对外担保或者设立营利性组织", .law, [], false⟩
theorem rule_c95021a4b8fc_14 (e : Evidence) :
    review check_c95021a4b8fc_14 e = branch check_c95021a4b8fc_14 ↔ matched check_c95021a4b8fc_14 e :=
  branch_iff check_c95021a4b8fc_14 e
example : tests check_c95021a4b8fc_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第三十三条（节选）　具备岸电使用条件的船舶靠泊岸电泊位的，应当使用岸电，国家另有规定的除外。
另有规定例外核对
-/
def check_5dcb054b2bcb_33 : Rule :=
  ⟨"具备岸电使用条件的船舶靠泊岸电泊位的，应当使用岸电，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_5dcb054b2bcb_33 (e : Evidence) :
    review check_5dcb054b2bcb_33 e = branch check_5dcb054b2bcb_33 ↔ matched check_5dcb054b2bcb_33 e :=
  branch_iff check_5dcb054b2bcb_33 e
example : tests check_5dcb054b2bcb_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
