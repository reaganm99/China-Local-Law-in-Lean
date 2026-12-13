import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第十七条（节选）　除国家及省规定以外，不得设置对片区管理机构的考核、检查和评比项目。
禁止事项明示除外核对
-/
def check_9698b9dfea35_17 : Rule :=
  ⟨"", .ban, "设置对片区管理机构的考核、检查和评比项目", "国家及省规定"⟩
theorem rule_9698b9dfea35_17 (e : Evidence) :
    (review check_9698b9dfea35_17 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9698b9dfea35_17.exception = .yes) ∧
    (review check_9698b9dfea35_17 e = ordinary check_9698b9dfea35_17.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9698b9dfea35_17.exception = .no ∧ e.happened check_9698b9dfea35_17.action = .yes) :=
  ⟨exception_iff check_9698b9dfea35_17 e, main_iff check_9698b9dfea35_17 e⟩
example : tests check_9698b9dfea35_17 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第十七条（节选）　纠纷当事人没有申请的，人民调解委员会可以主动调解，但纠纷当事人表示异议的除外。
可选事项明示除外核对
-/
def check_d4b4f63cb8ab_17 : Rule :=
  ⟨"纠纷当事人没有申请的，人民调解委员会", .option, "主动调解", "纠纷当事人表示异议的"⟩
theorem rule_d4b4f63cb8ab_17 (e : Evidence) :
    (review check_d4b4f63cb8ab_17 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d4b4f63cb8ab_17.exception = .yes) ∧
    (review check_d4b4f63cb8ab_17 e = ordinary check_d4b4f63cb8ab_17.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d4b4f63cb8ab_17.exception = .no ∧ e.happened check_d4b4f63cb8ab_17.action = .yes) :=
  ⟨exception_iff check_d4b4f63cb8ab_17 e, main_iff check_d4b4f63cb8ab_17 e⟩
example : tests check_d4b4f63cb8ab_17 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第十二条（节选）　除法律、法规或者国务院、省人民政府规定外，任何单位不得对企业进行考核、评比、达标、升级等活动。
禁止事项明示除外核对
-/
def check_638c84fa5d80_12 : Rule :=
  ⟨"任何单位", .ban, "对企业进行考核、评比、达标、升级等活动", "法律、法规或者国务院、省人民政府规定"⟩
theorem rule_638c84fa5d80_12 (e : Evidence) :
    (review check_638c84fa5d80_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_638c84fa5d80_12.exception = .yes) ∧
    (review check_638c84fa5d80_12 e = ordinary check_638c84fa5d80_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_638c84fa5d80_12.exception = .no ∧ e.happened check_638c84fa5d80_12.action = .yes) :=
  ⟨exception_iff check_638c84fa5d80_12 e, main_iff check_638c84fa5d80_12 e⟩
example : tests check_638c84fa5d80_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第五十五条（节选）　各级人民政府和有关部门制定与市场主体生产经营活动密切相关的政策措施，应当为市场主体留出必要的适应调整期，但涉及国家安全和公布后不立即施行将有碍施行的除外。
义务事项明示除外核对
-/
def check_7582db11e014_55 : Rule :=
  ⟨"各级人民政府和有关部门制定与市场主体生产经营活动密切相关的政策措施，", .duty, "为市场主体留出必要的适应调整期", "涉及国家安全和公布后不立即施行将有碍施行的"⟩
theorem rule_7582db11e014_55 (e : Evidence) :
    (review check_7582db11e014_55 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_7582db11e014_55.exception = .yes) ∧
    (review check_7582db11e014_55 e = ordinary check_7582db11e014_55.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_7582db11e014_55.exception = .no ∧ e.happened check_7582db11e014_55.action = .yes) :=
  ⟨exception_iff check_7582db11e014_55 e, main_iff check_7582db11e014_55 e⟩
example : tests check_7582db11e014_55 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三十条（节选）　经公证的民事法律行为、有法律意义的事实和文书，应当作为认定事实的根据，但有相反证据足以推翻该项公证的除外。
义务事项明示除外核对
-/
def check_76c26e2caae5_30 : Rule :=
  ⟨"经公证的民事法律行为、有法律意义的事实和文书，", .duty, "作为认定事实的根据", "有相反证据足以推翻该项公证的"⟩
theorem rule_76c26e2caae5_30 (e : Evidence) :
    (review check_76c26e2caae5_30 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_76c26e2caae5_30.exception = .yes) ∧
    (review check_76c26e2caae5_30 e = ordinary check_76c26e2caae5_30.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_76c26e2caae5_30.exception = .no ∧ e.happened check_76c26e2caae5_30.action = .yes) :=
  ⟨exception_iff check_76c26e2caae5_30 e, main_iff check_76c26e2caae5_30 e⟩
example : tests check_76c26e2caae5_30 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十三条（节选）　城市规划区内禁止建筑工程使用空心粘土砖。修缮列入历史文化保护的建筑物、构筑物等特殊工程除外。
禁止事项明示除外核对
-/
def check_f331111242ed_23 : Rule :=
  ⟨"城市规划区内", .ban, "建筑工程使用空心粘土砖", "修缮列入历史文化保护的建筑物、构筑物等特殊工程"⟩
theorem rule_f331111242ed_23 (e : Evidence) :
    (review check_f331111242ed_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f331111242ed_23.exception = .yes) ∧
    (review check_f331111242ed_23 e = ordinary check_f331111242ed_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f331111242ed_23.exception = .no ∧ e.happened check_f331111242ed_23.action = .yes) :=
  ⟨exception_iff check_f331111242ed_23 e, main_iff check_f331111242ed_23 e⟩
example : tests check_f331111242ed_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第十五条（节选）　除应急供水取水、无替代水源地区的居民生活用水以及为开展地下水监测、勘探、试验少量取水等法定情形外，禁止开采难以更新的地下水。
禁止事项明示除外核对
-/
def check_49950c55d872_15 : Rule :=
  ⟨"", .ban, "开采难以更新的地下水", "应急供水取水、无替代水源地区的居民生活用水以及为开展地下水监测、勘探、试验少量取水等法定情形"⟩
theorem rule_49950c55d872_15 (e : Evidence) :
    (review check_49950c55d872_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_49950c55d872_15.exception = .yes) ∧
    (review check_49950c55d872_15 e = ordinary check_49950c55d872_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_49950c55d872_15.exception = .no ∧ e.happened check_49950c55d872_15.action = .yes) :=
  ⟨exception_iff check_49950c55d872_15 e, main_iff check_49950c55d872_15 e⟩
example : tests check_49950c55d872_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十九条（节选）　城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_1c86b9f9bc44_29 : Rule :=
  ⟨"城市市区内", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_1c86b9f9bc44_29 (e : Evidence) :
    (review check_1c86b9f9bc44_29 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1c86b9f9bc44_29.exception = .yes) ∧
    (review check_1c86b9f9bc44_29 e = ordinary check_1c86b9f9bc44_29.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1c86b9f9bc44_29.exception = .no ∧ e.happened check_1c86b9f9bc44_29.action = .yes) :=
  ⟨exception_iff check_1c86b9f9bc44_29 e, main_iff check_1c86b9f9bc44_29 e⟩
example : tests check_1c86b9f9bc44_29 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第七条（节选）　水生植物覆盖率高的水域，经设区的市人民政府渔业行政主管部门核实后，人工养殖面积可以放宽到30%。省人民政府另有规定的除外。
可选事项明示除外核对
-/
def check_8d566647e2ed_7 : Rule :=
  ⟨"水生植物覆盖率高的水域，经设区的市人民政府渔业行政主管部门核实后，人工养殖面积", .option, "放宽到30%", "省人民政府另有规定的"⟩
theorem rule_8d566647e2ed_7 (e : Evidence) :
    (review check_8d566647e2ed_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8d566647e2ed_7.exception = .yes) ∧
    (review check_8d566647e2ed_7 e = ordinary check_8d566647e2ed_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8d566647e2ed_7.exception = .no ∧ e.happened check_8d566647e2ed_7.action = .yes) :=
  ⟨exception_iff check_8d566647e2ed_7 e, main_iff check_8d566647e2ed_7 e⟩
example : tests check_8d566647e2ed_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第十九条（节选）　营业性组台演出应当由演出经纪机构举办，但演出场所经营单位在本单位经营的场所举办营业性组台演出除外。
义务事项明示除外核对
-/
def check_fe34fe33036a_19 : Rule :=
  ⟨"营业性组台演出", .duty, "由演出经纪机构举办", "演出场所经营单位在本单位经营的场所举办营业性组台演出"⟩
theorem rule_fe34fe33036a_19 (e : Evidence) :
    (review check_fe34fe33036a_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_fe34fe33036a_19.exception = .yes) ∧
    (review check_fe34fe33036a_19 e = ordinary check_fe34fe33036a_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_fe34fe33036a_19.exception = .no ∧ e.happened check_fe34fe33036a_19.action = .yes) :=
  ⟨exception_iff check_fe34fe33036a_19 e, main_iff check_fe34fe33036a_19 e⟩
example : tests check_fe34fe33036a_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十四条（节选）　基本水文监测资料应当依法公开，但属于国家秘密的除外。
义务事项明示除外核对
-/
def check_bca1ff00ceb9_24 : Rule :=
  ⟨"基本水文监测资料", .duty, "依法公开", "属于国家秘密的"⟩
theorem rule_bca1ff00ceb9_24 (e : Evidence) :
    (review check_bca1ff00ceb9_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_bca1ff00ceb9_24.exception = .yes) ∧
    (review check_bca1ff00ceb9_24 e = ordinary check_bca1ff00ceb9_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_bca1ff00ceb9_24.exception = .no ∧ e.happened check_bca1ff00ceb9_24.action = .yes) :=
  ⟨exception_iff check_bca1ff00ceb9_24 e, main_iff check_bca1ff00ceb9_24 e⟩
example : tests check_bca1ff00ceb9_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第二十四条（节选）　禁止携带犬、猫等宠物乘坐公共交通工具、进入室内公共场所和设有禁入标志的室外公共场所，但盲人携带导盲犬除外。
禁止事项明示除外核对
-/
def check_e5f7a5454c9e_24 : Rule :=
  ⟨"", .ban, "携带犬、猫等宠物乘坐公共交通工具、进入室内公共场所和设有禁入标志的室外公共场所", "盲人携带导盲犬"⟩
theorem rule_e5f7a5454c9e_24 (e : Evidence) :
    (review check_e5f7a5454c9e_24 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_e5f7a5454c9e_24.exception = .yes) ∧
    (review check_e5f7a5454c9e_24 e = ordinary check_e5f7a5454c9e_24.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_e5f7a5454c9e_24.exception = .no ∧ e.happened check_e5f7a5454c9e_24.action = .yes) :=
  ⟨exception_iff check_e5f7a5454c9e_24 e, main_iff check_e5f7a5454c9e_24 e⟩
example : tests check_e5f7a5454c9e_24 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第四条（节选）　禁止向学校收取任何行政性、事业性、公益性费用，但法律法规和省人民政府规定的除外。
禁止事项明示除外核对
-/
def check_6a0d08999792_4 : Rule :=
  ⟨"", .ban, "向学校收取任何行政性、事业性、公益性费用", "法律法规和省人民政府规定的"⟩
theorem rule_6a0d08999792_4 (e : Evidence) :
    (review check_6a0d08999792_4 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6a0d08999792_4.exception = .yes) ∧
    (review check_6a0d08999792_4 e = ordinary check_6a0d08999792_4.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6a0d08999792_4.exception = .no ∧ e.happened check_6a0d08999792_4.action = .yes) :=
  ⟨exception_iff check_6a0d08999792_4 e, main_iff check_6a0d08999792_4 e⟩
example : tests check_6a0d08999792_4 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第五条（节选）　学校或教师不得收费代学生购买个人学习、生活、娱乐用品，但课本以及必需的作业本除外。
禁止事项明示除外核对
-/
def check_6a0d08999792_5 : Rule :=
  ⟨"学校或教师", .ban, "收费代学生购买个人学习、生活、娱乐用品", "课本以及必需的作业本"⟩
theorem rule_6a0d08999792_5 (e : Evidence) :
    (review check_6a0d08999792_5 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6a0d08999792_5.exception = .yes) ∧
    (review check_6a0d08999792_5 e = ordinary check_6a0d08999792_5.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6a0d08999792_5.exception = .no ∧ e.happened check_6a0d08999792_5.action = .yes) :=
  ⟨exception_iff check_6a0d08999792_5 e, main_iff check_6a0d08999792_5 e⟩
example : tests check_6a0d08999792_5 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安徽省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecef5cf160d66
原文节选
第二十八条（节选）　投递的快件注明为易碎品及外包装出现明显破损等异常情况的，快递企业投递人员应当告知收件人先验收内件再签收。快递企业与寄件人另有约定的除外。
义务事项明示除外核对
-/
def check_38ca8aab94c8_28 : Rule :=
  ⟨"投递的快件注明为易碎品及外包装出现明显破损等异常情况的，快递企业投递人员", .duty, "告知收件人先验收内件再签收", "快递企业与寄件人另有约定的"⟩
theorem rule_38ca8aab94c8_28 (e : Evidence) :
    (review check_38ca8aab94c8_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_38ca8aab94c8_28.exception = .yes) ∧
    (review check_38ca8aab94c8_28 e = ordinary check_38ca8aab94c8_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_38ca8aab94c8_28.exception = .no ∧ e.happened check_38ca8aab94c8_28.action = .yes) :=
  ⟨exception_iff check_38ca8aab94c8_28 e, main_iff check_38ca8aab94c8_28 e⟩
example : tests check_38ca8aab94c8_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
