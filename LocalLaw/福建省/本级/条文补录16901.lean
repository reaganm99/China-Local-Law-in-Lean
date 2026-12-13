import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十二条（节选）　孕妇有以下情况的，应当进行产前诊断：（一）羊水过多或者过少的；（二）胎儿发育异常或者有畸形可能的；
按共同前提逐项核对前两项归属
-/
def check_66e0ce365311_12 : Rule :=
  ⟨"孕妇有以下情况的，应当进行产前诊断", .member, "羊水过多或者过少的", "胎儿发育异常或者有畸形可能的"⟩
theorem rule_66e0ce365311_12 (e : Evidence) (i : Position) :
    review check_66e0ce365311_12 e i = .listed ↔
    e.applies check_66e0ce365311_12 i (words check_66e0ce365311_12 i) = .yes ∧
    e.fact check_66e0ce365311_12 i (words check_66e0ce365311_12 i) = .yes :=
  positive_iff check_66e0ce365311_12 e i
example : tests check_66e0ce365311_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第十五条（节选）　单位和个人从事海域和内陆水域养殖活动的，应当遵守下列规定:（一）养殖范围和规模符合养殖规划的要求；（二）按规定建立养殖生产台帐，如实填写并保存生产、用药和产品销售记录；
按共同前提逐项核对前两项归属
-/
def check_8324ad2d5752_15 : Rule :=
  ⟨"单位和个人从事海域和内陆水域养殖活动的，应当遵守下列规定", .member, "养殖范围和规模符合养殖规划的要求", "按规定建立养殖生产台帐，如实填写并保存生产、用药和产品销售记录"⟩
theorem rule_8324ad2d5752_15 (e : Evidence) (i : Position) :
    review check_8324ad2d5752_15 e i = .listed ↔
    e.applies check_8324ad2d5752_15 i (words check_8324ad2d5752_15 i) = .yes ∧
    e.fact check_8324ad2d5752_15 i (words check_8324ad2d5752_15 i) = .yes :=
  positive_iff check_8324ad2d5752_15 e i
example : tests check_8324ad2d5752_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第七十条（节选）　机动车驾驶人有下列行为之一的，处以警告或者二百元罚款:（一）驾驶未经公安机关交通管理部门登记或者未取得合法有效的上道路行驶凭证的机动车的；（二）驾驶安全设施不全或者机件不符合技术标准等具有安全隐患的机动车的；
按共同前提逐项核对前两项归属
-/
def check_cfc84faa2a5f_70 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处以警告或者二百元罚款", .member, "驾驶未经公安机关交通管理部门登记或者未取得合法有效的上道路行驶凭证的机动车的", "驾驶安全设施不全或者机件不符合技术标准等具有安全隐患的机动车的"⟩
theorem rule_cfc84faa2a5f_70 (e : Evidence) (i : Position) :
    review check_cfc84faa2a5f_70 e i = .listed ↔
    e.applies check_cfc84faa2a5f_70 i (words check_cfc84faa2a5f_70 i) = .yes ∧
    e.fact check_cfc84faa2a5f_70 i (words check_cfc84faa2a5f_70 i) = .yes :=
  positive_iff check_cfc84faa2a5f_70 e i
example : tests check_cfc84faa2a5f_70 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十七条（节选）　经依法批准进行野外用火的，应当在批准的时间和地点用火，并符合下列要求：（一）森林火险等级在三级以下；（二）开设水平距十米以上防火隔离带；
按共同前提逐项核对前两项归属
-/
def check_7241dc953955_17 : Rule :=
  ⟨"经依法批准进行野外用火的，应当在批准的时间和地点用火，并符合下列要求", .member, "森林火险等级在三级以下", "开设水平距十米以上防火隔离带"⟩
theorem rule_7241dc953955_17 (e : Evidence) (i : Position) :
    review check_7241dc953955_17 e i = .listed ↔
    e.applies check_7241dc953955_17 i (words check_7241dc953955_17 i) = .yes ∧
    e.fact check_7241dc953955_17 i (words check_7241dc953955_17 i) = .yes :=
  positive_iff check_7241dc953955_17 e i
example : tests check_7241dc953955_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十五条（节选）　沿海县级以上地方人民政府应当加强对出海船舶管理工作的领导，推进执法场所、设备和队伍建设：（一）设区的市人民政府应当在一级以上渔港设立综合执法场所，配备必要的执法船艇、执法车辆等交通工具；（二）县级人民政府应当设立违法违规船舶暂扣点，开展违法违规船舶停泊、看护等工作；
按共同前提逐项核对前两项归属
-/
def check_2a297d8fe7c6_15 : Rule :=
  ⟨"沿海县级以上地方人民政府应当加强对出海船舶管理工作的领导，推进执法场所、设备和队伍建设", .member, "设区的市人民政府应当在一级以上渔港设立综合执法场所，配备必要的执法船艇、执法车辆等交通工具", "县级人民政府应当设立违法违规船舶暂扣点，开展违法违规船舶停泊、看护等工作"⟩
theorem rule_2a297d8fe7c6_15 (e : Evidence) (i : Position) :
    review check_2a297d8fe7c6_15 e i = .listed ↔
    e.applies check_2a297d8fe7c6_15 i (words check_2a297d8fe7c6_15 i) = .yes ∧
    e.fact check_2a297d8fe7c6_15 i (words check_2a297d8fe7c6_15 i) = .yes :=
  positive_iff check_2a297d8fe7c6_15 e i
example : tests check_2a297d8fe7c6_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第四十六条（节选）　违反本条例规定，牲畜定点屠宰场点有下列情形之一的，由县级以上地方人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，并处五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由发证机关依法吊销牲畜屠宰证书，并收回相应标志牌：（一）未按照规定建立并遵守牲畜进场点查验登记制度、牲畜产品出场点记录制度的；（二）未按照规定签订、保存委托屠宰协议的；
按共同前提逐项核对前两项归属
-/
def check_f61940fa982d_46 : Rule :=
  ⟨"违反本条例规定，牲畜定点屠宰场点有下列情形之一的，由县级以上地方人民政府农业农村主管部门责令改正，给予警告；拒不改正的，责令停业整顿，并处五千元以上五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款；情节严重的，由发证机关依法吊销牲畜屠宰证书，并收回相应标志牌", .member, "未按照规定建立并遵守牲畜进场点查验登记制度、牲畜产品出场点记录制度的", "未按照规定签订、保存委托屠宰协议的"⟩
theorem rule_f61940fa982d_46 (e : Evidence) (i : Position) :
    review check_f61940fa982d_46 e i = .listed ↔
    e.applies check_f61940fa982d_46 i (words check_f61940fa982d_46 i) = .yes ∧
    e.fact check_f61940fa982d_46 i (words check_f61940fa982d_46 i) = .yes :=
  positive_iff check_f61940fa982d_46 e i
example : tests check_f61940fa982d_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第二十条（节选）　国家级和省级生态公益林应当根据生态区位和生态状况，统一实行分级保护：（一）一级保护，为纳入生态保护红线划定区域的生态公益林；（二）二级保护，为生态保护红线以外的国家级生态公益林和部分生态区位重要或者生态状况脆弱的省级生态公益林；
按共同前提逐项核对前两项归属
-/
def check_f4396bc09c9d_20 : Rule :=
  ⟨"国家级和省级生态公益林应当根据生态区位和生态状况，统一实行分级保护", .member, "一级保护，为纳入生态保护红线划定区域的生态公益林", "二级保护，为生态保护红线以外的国家级生态公益林和部分生态区位重要或者生态状况脆弱的省级生态公益林"⟩
theorem rule_f4396bc09c9d_20 (e : Evidence) (i : Position) :
    review check_f4396bc09c9d_20 e i = .listed ↔
    e.applies check_f4396bc09c9d_20 i (words check_f4396bc09c9d_20 i) = .yes ∧
    e.fact check_f4396bc09c9d_20 i (words check_f4396bc09c9d_20 i) = .yes :=
  positive_iff check_f4396bc09c9d_20 e i
example : tests check_f4396bc09c9d_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第六条（节选）　禁毒委员会的职责是：(一)制定本行政区域禁毒工作规划、年度工作目标；(二)建立禁毒协调合作机制和信息共享制度；
按共同前提逐项核对前两项归属
-/
def check_573f0acfc483_6 : Rule :=
  ⟨"禁毒委员会的职责是", .member, "制定本行政区域禁毒工作规划、年度工作目标", "建立禁毒协调合作机制和信息共享制度"⟩
theorem rule_573f0acfc483_6 (e : Evidence) (i : Position) :
    review check_573f0acfc483_6 e i = .listed ↔
    e.applies check_573f0acfc483_6 i (words check_573f0acfc483_6 i) = .yes ∧
    e.fact check_573f0acfc483_6 i (words check_573f0acfc483_6 i) = .yes :=
  positive_iff check_573f0acfc483_6 e i
example : tests check_573f0acfc483_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三十五条（节选）　社区戒毒协议应当包括以下内容：(一)戒毒人员享有的权利和可以获得的帮助；(二)戒毒人员应当遵守的规定；
按共同前提逐项核对前两项归属
-/
def check_573f0acfc483_35 : Rule :=
  ⟨"社区戒毒协议应当包括以下内容", .member, "戒毒人员享有的权利和可以获得的帮助", "戒毒人员应当遵守的规定"⟩
theorem rule_573f0acfc483_35 (e : Evidence) (i : Position) :
    review check_573f0acfc483_35 e i = .listed ↔
    e.applies check_573f0acfc483_35 i (words check_573f0acfc483_35 i) = .yes ∧
    e.fact check_573f0acfc483_35 i (words check_573f0acfc483_35 i) = .yes :=
  positive_iff check_573f0acfc483_35 e i
example : tests check_573f0acfc483_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第三十二条（节选）　县级以上地方人民政府文化主管部门应当采取有效措施，对代表性项目实行分类保护：（一）对濒临消失的、活态传承较为困难的项目，应当制定抢救性保护方案，优先拨付实施抢救性保护所需经费，将其内容、表现形式、技艺流程等予以记录、整理，编印图书，制作影音资料，建立档案，进行抢救性保护；（二）对受众较为广泛、活态传承基础较好的项目，通过认定代表性传承人、培养后继人才、扶持传习基地等方式，进行传承性保护；
按共同前提逐项核对前两项归属
-/
def check_a7b32e078eb1_32 : Rule :=
  ⟨"县级以上地方人民政府文化主管部门应当采取有效措施，对代表性项目实行分类保护", .member, "对濒临消失的、活态传承较为困难的项目，应当制定抢救性保护方案，优先拨付实施抢救性保护所需经费，将其内容、表现形式、技艺流程等予以记录、整理，编印图书，制作影音资料，建立档案，进行抢救性保护", "对受众较为广泛、活态传承基础较好的项目，通过认定代表性传承人、培养后继人才、扶持传习基地等方式，进行传承性保护"⟩
theorem rule_a7b32e078eb1_32 (e : Evidence) (i : Position) :
    review check_a7b32e078eb1_32 e i = .listed ↔
    e.applies check_a7b32e078eb1_32 i (words check_a7b32e078eb1_32 i) = .yes ∧
    e.fact check_a7b32e078eb1_32 i (words check_a7b32e078eb1_32 i) = .yes :=
  positive_iff check_a7b32e078eb1_32 e i
example : tests check_a7b32e078eb1_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
