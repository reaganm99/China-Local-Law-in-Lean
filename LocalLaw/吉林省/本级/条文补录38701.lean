import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十三条（节选）　将常务委员会会议对各项报告的审议意见，交报告机关研究处理。
机构职责、服务范围及款项承担
-/
-- 核对常委会会议审议意见的研究处理对象。第一项取「各项报告的审议意见」这类主体或条件，第二项取「报告机关」这类对应事项。
def listedPair_896b435b3e96_33 (scope item : String) : Bool :=
  (["各项报告的审议意见"] : List String).contains scope && (["报告机关"] : List String).contains item
theorem rule_896b435b3e96_33 (s i : String) :
    listedPair_896b435b3e96_33 s i = true ↔ s ∈ (["各项报告的审议意见"] : List String) ∧ i ∈ (["报告机关"] : List String) := by
  simp only [listedPair_896b435b3e96_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_896b435b3e96_33 "各项报告的审议意见" "报告机关" = true := by decide
example : listedPair_896b435b3e96_33 "各项报告的审议意见" "报告机关" = true := by decide
example : listedPair_896b435b3e96_33 "各项报告的审议意见" "未列事项" = false := by decide
example : listedPair_896b435b3e96_33 "未列对象" "报告机关" = false := by decide

/- 《吉林省人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a3304a0d2ec8
原文节选
第十条（节选）　任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员。
机构职责、服务范围及款项承担
-/
-- 核对省法院所列任免职务，不含其他法院。第一项取「省高级人民法院」这类主体或条件，第二项取「副院长」这类对应事项。
def listedPair_9dd387639822_10 (scope item : String) : Bool :=
  (["省高级人民法院"] : List String).contains scope && (["副院长", "审判委员会委员", "庭长", "副庭长", "审判员"] : List String).contains item
theorem rule_9dd387639822_10 (s i : String) :
    listedPair_9dd387639822_10 s i = true ↔ s ∈ (["省高级人民法院"] : List String) ∧ i ∈ (["副院长", "审判委员会委员", "庭长", "副庭长", "审判员"] : List String) := by
  simp only [listedPair_9dd387639822_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9dd387639822_10 "省高级人民法院" "副院长" = true := by decide
example : listedPair_9dd387639822_10 "省高级人民法院" "审判员" = true := by decide
example : listedPair_9dd387639822_10 "省高级人民法院" "未列事项" = false := by decide
example : listedPair_9dd387639822_10 "未列对象" "审判员" = false := by decide

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四十八条（节选）　除本章规定外，区域性、行业性工资集体协商其他程序，依照本条例第四章、第五章、第六章、第七章规定的协商、报送、审查、监督和争议处理程序执行。
机构职责、服务范围及款项承担
-/
-- 限本章规定外的工资集体协商程序，适用本条例第四至第七章。第一项取「区域性」这类主体或条件，第二项取「协商」这类对应事项。
def listedPair_044effc70ce4_48 (scope item : String) : Bool :=
  (["区域性", "行业性"] : List String).contains scope && (["协商", "报送", "审查", "监督", "争议处理"] : List String).contains item
theorem rule_044effc70ce4_48 (s i : String) :
    listedPair_044effc70ce4_48 s i = true ↔ s ∈ (["区域性", "行业性"] : List String) ∧ i ∈ (["协商", "报送", "审查", "监督", "争议处理"] : List String) := by
  simp only [listedPair_044effc70ce4_48, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_044effc70ce4_48 "区域性" "协商" = true := by decide
example : listedPair_044effc70ce4_48 "行业性" "争议处理" = true := by decide
example : listedPair_044effc70ce4_48 "区域性" "未列事项" = false := by decide
example : listedPair_044effc70ce4_48 "未列对象" "争议处理" = false := by decide

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三十三条（节选）　科技成果转化的财政经费，主要用于科技成果转化的引导资金、贷款贴息、补助资金和风险投资以及其他促进科技成果转化的资金用途。
机构职责、服务范围及款项承担
-/
-- 核对主要资金用途。第一项取「科技成果转化的财政经费」这类主体或条件，第二项取「引导资金」这类对应事项。
def listedPair_4624ad00a18e_33 (scope item : String) : Bool :=
  (["科技成果转化的财政经费"] : List String).contains scope && (["引导资金", "贷款贴息", "补助资金", "风险投资"] : List String).contains item
theorem rule_4624ad00a18e_33 (s i : String) :
    listedPair_4624ad00a18e_33 s i = true ↔ s ∈ (["科技成果转化的财政经费"] : List String) ∧ i ∈ (["引导资金", "贷款贴息", "补助资金", "风险投资"] : List String) := by
  simp only [listedPair_4624ad00a18e_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4624ad00a18e_33 "科技成果转化的财政经费" "引导资金" = true := by decide
example : listedPair_4624ad00a18e_33 "科技成果转化的财政经费" "风险投资" = true := by decide
example : listedPair_4624ad00a18e_33 "科技成果转化的财政经费" "未列事项" = false := by decide
example : listedPair_4624ad00a18e_33 "未列对象" "风险投资" = false := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第十条（节选）　公证机构一般为事业单位法人。
机构职责、服务范围及款项承担
-/
-- 核对一般组织形式，不排除其他法定形式。第一项取「公证机构」这类主体或条件，第二项取「事业单位法人」这类对应事项。
def listedPair_250f28f7f8c9_10 (scope item : String) : Bool :=
  (["公证机构"] : List String).contains scope && (["事业单位法人"] : List String).contains item
theorem rule_250f28f7f8c9_10 (s i : String) :
    listedPair_250f28f7f8c9_10 s i = true ↔ s ∈ (["公证机构"] : List String) ∧ i ∈ (["事业单位法人"] : List String) := by
  simp only [listedPair_250f28f7f8c9_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_250f28f7f8c9_10 "公证机构" "事业单位法人" = true := by decide
example : listedPair_250f28f7f8c9_10 "公证机构" "事业单位法人" = true := by decide
example : listedPair_250f28f7f8c9_10 "公证机构" "未列事项" = false := by decide
example : listedPair_250f28f7f8c9_10 "未列对象" "事业单位法人" = false := by decide

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第十一条（节选）　公证机构的执业区域以所在的设区的市和自治州辖区为执业区域。
机构职责、服务范围及款项承担
-/
-- 执业区域限机构所在的市或州辖区。第一项取「公证机构」这类主体或条件，第二项取「设区的市」这类对应事项。
def listedPair_250f28f7f8c9_11 (scope item : String) : Bool :=
  (["公证机构"] : List String).contains scope && (["设区的市", "自治州"] : List String).contains item
theorem rule_250f28f7f8c9_11 (s i : String) :
    listedPair_250f28f7f8c9_11 s i = true ↔ s ∈ (["公证机构"] : List String) ∧ i ∈ (["设区的市", "自治州"] : List String) := by
  simp only [listedPair_250f28f7f8c9_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_250f28f7f8c9_11 "公证机构" "设区的市" = true := by decide
example : listedPair_250f28f7f8c9_11 "公证机构" "自治州" = true := by decide
example : listedPair_250f28f7f8c9_11 "公证机构" "未列事项" = false := by decide
example : listedPair_250f28f7f8c9_11 "未列对象" "自治州" = false := by decide

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第十七条（节选）　农村公路日常养护方式逐步由群众性养护和季节性养护向专业性和经常性养护转变。
机构职责、服务范围及款项承担
-/
-- 核对逐步转变的目标形式，非现状判断。第一项取「农村公路日常养护」这类主体或条件，第二项取「专业性」这类对应事项。
def listedPair_2bc483dbde76_17 (scope item : String) : Bool :=
  (["农村公路日常养护"] : List String).contains scope && (["专业性", "经常性"] : List String).contains item
theorem rule_2bc483dbde76_17 (s i : String) :
    listedPair_2bc483dbde76_17 s i = true ↔ s ∈ (["农村公路日常养护"] : List String) ∧ i ∈ (["专业性", "经常性"] : List String) := by
  simp only [listedPair_2bc483dbde76_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_2bc483dbde76_17 "农村公路日常养护" "专业性" = true := by decide
example : listedPair_2bc483dbde76_17 "农村公路日常养护" "经常性" = true := by decide
example : listedPair_2bc483dbde76_17 "农村公路日常养护" "未列事项" = false := by decide
example : listedPair_2bc483dbde76_17 "未列对象" "经常性" = false := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十六条（节选）　集体林地、草地、果园、渔塘等农村土地的发包收入按土地权属归所有者所有。
机构职责、服务范围及款项承担
-/
-- 发包收入按土地权属归对应所有者。第一项取「集体林地」这类主体或条件，第二项取「所有者」这类对应事项。
def listedPair_a225ee1f527c_26 (scope item : String) : Bool :=
  (["集体林地", "草地", "果园", "渔塘"] : List String).contains scope && (["所有者"] : List String).contains item
theorem rule_a225ee1f527c_26 (s i : String) :
    listedPair_a225ee1f527c_26 s i = true ↔ s ∈ (["集体林地", "草地", "果园", "渔塘"] : List String) ∧ i ∈ (["所有者"] : List String) := by
  simp only [listedPair_a225ee1f527c_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a225ee1f527c_26 "集体林地" "所有者" = true := by decide
example : listedPair_a225ee1f527c_26 "渔塘" "所有者" = true := by decide
example : listedPair_a225ee1f527c_26 "集体林地" "未列事项" = false := by decide
example : listedPair_a225ee1f527c_26 "未列对象" "所有者" = false := by decide

/- 《吉林省农村土地承包经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea4c0029c5
原文节选
第二十八条（节选）　集体经济组织应当按照县级土地利用总体规划和水土保持规划，治理开发"四荒"。
机构职责、服务范围及款项承担
-/
-- 核对治理开发四荒所须遵循的规划。第一项取「集体经济组织」这类主体或条件，第二项取「县级土地利用总体规划」这类对应事项。
def listedPair_a225ee1f527c_28 (scope item : String) : Bool :=
  (["集体经济组织"] : List String).contains scope && (["县级土地利用总体规划", "水土保持规划"] : List String).contains item
theorem rule_a225ee1f527c_28 (s i : String) :
    listedPair_a225ee1f527c_28 s i = true ↔ s ∈ (["集体经济组织"] : List String) ∧ i ∈ (["县级土地利用总体规划", "水土保持规划"] : List String) := by
  simp only [listedPair_a225ee1f527c_28, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a225ee1f527c_28 "集体经济组织" "县级土地利用总体规划" = true := by decide
example : listedPair_a225ee1f527c_28 "集体经济组织" "水土保持规划" = true := by decide
example : listedPair_a225ee1f527c_28 "集体经济组织" "未列事项" = false := by decide
example : listedPair_a225ee1f527c_28 "未列对象" "水土保持规划" = false := by decide

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第四十四条（节选）　农村审计人员工作补贴，比照同级国家审计人员工作补贴的有关规定执行。
机构职责、服务范围及款项承担
-/
-- 核对比照的同级待遇依据。第一项取「农村审计人员工作补贴」这类主体或条件，第二项取「同级国家审计人员工作补贴」这类对应事项。
def listedPair_533c0384460f_44 (scope item : String) : Bool :=
  (["农村审计人员工作补贴"] : List String).contains scope && (["同级国家审计人员工作补贴"] : List String).contains item
theorem rule_533c0384460f_44 (s i : String) :
    listedPair_533c0384460f_44 s i = true ↔ s ∈ (["农村审计人员工作补贴"] : List String) ∧ i ∈ (["同级国家审计人员工作补贴"] : List String) := by
  simp only [listedPair_533c0384460f_44, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_533c0384460f_44 "农村审计人员工作补贴" "同级国家审计人员工作补贴" = true := by decide
example : listedPair_533c0384460f_44 "农村审计人员工作补贴" "同级国家审计人员工作补贴" = true := by decide
example : listedPair_533c0384460f_44 "农村审计人员工作补贴" "未列事项" = false := by decide
example : listedPair_533c0384460f_44 "未列对象" "同级国家审计人员工作补贴" = false := by decide

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十三条（节选）　国家投入的特大抗旱补助费，主要用于补助遭受严重干旱灾害的区域旱情监测，兴建应急抗旱水源和抗旱设施，添置提运水设备及运行的费用。
机构职责、服务范围及款项承担
-/
-- 限国家投入对严重干旱灾害区域的主要补助用途。第一项取「特大抗旱补助费」这类主体或条件，第二项取「旱情监测」这类对应事项。
def listedPair_0499cfb75e65_13 (scope item : String) : Bool :=
  (["特大抗旱补助费"] : List String).contains scope && (["旱情监测", "应急抗旱水源", "抗旱设施"] : List String).contains item
theorem rule_0499cfb75e65_13 (s i : String) :
    listedPair_0499cfb75e65_13 s i = true ↔ s ∈ (["特大抗旱补助费"] : List String) ∧ i ∈ (["旱情监测", "应急抗旱水源", "抗旱设施"] : List String) := by
  simp only [listedPair_0499cfb75e65_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0499cfb75e65_13 "特大抗旱补助费" "旱情监测" = true := by decide
example : listedPair_0499cfb75e65_13 "特大抗旱补助费" "抗旱设施" = true := by decide
example : listedPair_0499cfb75e65_13 "特大抗旱补助费" "未列事项" = false := by decide
example : listedPair_0499cfb75e65_13 "未列对象" "抗旱设施" = false := by decide

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第九条（节选）　集体经济组织兴办的企业、事业所形成的新增资产，全部归集体经济组织所有。
机构职责、服务范围及款项承担
-/
-- 仅核对该组织兴办的企事业所形成新增资产的归属。第一项取「企业」这类主体或条件，第二项取「集体经济组织」这类对应事项。
def listedPair_4837add5bd72_9 (scope item : String) : Bool :=
  (["企业", "事业"] : List String).contains scope && (["集体经济组织"] : List String).contains item
theorem rule_4837add5bd72_9 (s i : String) :
    listedPair_4837add5bd72_9 s i = true ↔ s ∈ (["企业", "事业"] : List String) ∧ i ∈ (["集体经济组织"] : List String) := by
  simp only [listedPair_4837add5bd72_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4837add5bd72_9 "企业" "集体经济组织" = true := by decide
example : listedPair_4837add5bd72_9 "事业" "集体经济组织" = true := by decide
example : listedPair_4837add5bd72_9 "企业" "未列事项" = false := by decide
example : listedPair_4837add5bd72_9 "未列对象" "集体经济组织" = false := by decide

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第二十六条（节选）　由骨干管网到成片开发小区的支线管网和小区内的供热管线的建设资金由建设单位承担。
机构职责、服务范围及款项承担
-/
-- 限骨干管网至成片开发小区的支线和小区内供热管线，核对建设资金承担人。第一项取「支线管网」这类主体或条件，第二项取「建设单位」这类对应事项。
def listedPair_1e8b5130c80e_26 (scope item : String) : Bool :=
  (["支线管网", "供热管线"] : List String).contains scope && (["建设单位"] : List String).contains item
theorem rule_1e8b5130c80e_26 (s i : String) :
    listedPair_1e8b5130c80e_26 s i = true ↔ s ∈ (["支线管网", "供热管线"] : List String) ∧ i ∈ (["建设单位"] : List String) := by
  simp only [listedPair_1e8b5130c80e_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1e8b5130c80e_26 "支线管网" "建设单位" = true := by decide
example : listedPair_1e8b5130c80e_26 "供热管线" "建设单位" = true := by decide
example : listedPair_1e8b5130c80e_26 "支线管网" "未列事项" = false := by decide
example : listedPair_1e8b5130c80e_26 "未列对象" "建设单位" = false := by decide

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十五条（节选）　水网工程应当按照“谁投资、谁所有，谁受益、谁负担”的原则依法明晰所有权、经营权和管理权。
机构职责、服务范围及款项承担
-/
-- 依投资归属及受益负担原则依法明晰的权利类别。第一项取「水网工程」这类主体或条件，第二项取「所有权」这类对应事项。
def listedPair_c24229e3dc52_15 (scope item : String) : Bool :=
  (["水网工程"] : List String).contains scope && (["所有权", "经营权", "管理权"] : List String).contains item
theorem rule_c24229e3dc52_15 (s i : String) :
    listedPair_c24229e3dc52_15 s i = true ↔ s ∈ (["水网工程"] : List String) ∧ i ∈ (["所有权", "经营权", "管理权"] : List String) := by
  simp only [listedPair_c24229e3dc52_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_c24229e3dc52_15 "水网工程" "所有权" = true := by decide
example : listedPair_c24229e3dc52_15 "水网工程" "管理权" = true := by decide
example : listedPair_c24229e3dc52_15 "水网工程" "未列事项" = false := by decide
example : listedPair_c24229e3dc52_15 "未列对象" "管理权" = false := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第九条（节选）　对行政执法公示制度落实情况进行监督，主要包括行政执法主体、人员、职责、权限、依据、程序、监督方式、救济渠道等行政执法信息向社会公开；
机构职责、服务范围及款项承担
-/
-- 核对监督公开的部分信息类别。第一项取「行政执法公示」这类主体或条件，第二项取「职责」这类对应事项。
def listedPair_bf93147cfd79_9 (scope item : String) : Bool :=
  (["行政执法公示"] : List String).contains scope && (["职责", "权限", "依据", "程序", "监督方式", "救济渠道"] : List String).contains item
theorem rule_bf93147cfd79_9 (s i : String) :
    listedPair_bf93147cfd79_9 s i = true ↔ s ∈ (["行政执法公示"] : List String) ∧ i ∈ (["职责", "权限", "依据", "程序", "监督方式", "救济渠道"] : List String) := by
  simp only [listedPair_bf93147cfd79_9, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bf93147cfd79_9 "行政执法公示" "职责" = true := by decide
example : listedPair_bf93147cfd79_9 "行政执法公示" "救济渠道" = true := by decide
example : listedPair_bf93147cfd79_9 "行政执法公示" "未列事项" = false := by decide
example : listedPair_bf93147cfd79_9 "未列对象" "救济渠道" = false := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十条（节选）　对行政执法全过程记录制度落实情况进行监督，主要包括通过文字、音像等方式，对执法活动进行全过程记录并归档，实现全过程留痕和可回溯管理等。
机构职责、服务范围及款项承担
-/
-- 核对监督涉及的记录方式，归档和留痕另核。第一项取「全过程记录」这类主体或条件，第二项取「文字」这类对应事项。
def listedPair_bf93147cfd79_10 (scope item : String) : Bool :=
  (["全过程记录"] : List String).contains scope && (["文字", "音像"] : List String).contains item
theorem rule_bf93147cfd79_10 (s i : String) :
    listedPair_bf93147cfd79_10 s i = true ↔ s ∈ (["全过程记录"] : List String) ∧ i ∈ (["文字", "音像"] : List String) := by
  simp only [listedPair_bf93147cfd79_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bf93147cfd79_10 "全过程记录" "文字" = true := by decide
example : listedPair_bf93147cfd79_10 "全过程记录" "音像" = true := by decide
example : listedPair_bf93147cfd79_10 "全过程记录" "未列事项" = false := by decide
example : listedPair_bf93147cfd79_10 "未列对象" "音像" = false := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十一条（节选）　对重大行政执法决定法制审核制度落实情况进行监督，主要包括明确法制审核主体、范围、内容、程序、责任等，对执法主体、执法权限、执法程序、事实认定、法律适用和执法文书等法制审核。
机构职责、服务范围及款项承担
-/
-- 限重大行政执法决定法制审核的内容。第一项取「法制审核」这类主体或条件，第二项取「执法主体」这类对应事项。
def listedPair_bf93147cfd79_11 (scope item : String) : Bool :=
  (["法制审核"] : List String).contains scope && (["执法主体", "执法权限", "执法程序", "事实认定", "法律适用", "执法文书"] : List String).contains item
theorem rule_bf93147cfd79_11 (s i : String) :
    listedPair_bf93147cfd79_11 s i = true ↔ s ∈ (["法制审核"] : List String) ∧ i ∈ (["执法主体", "执法权限", "执法程序", "事实认定", "法律适用", "执法文书"] : List String) := by
  simp only [listedPair_bf93147cfd79_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bf93147cfd79_11 "法制审核" "执法主体" = true := by decide
example : listedPair_bf93147cfd79_11 "法制审核" "执法文书" = true := by decide
example : listedPair_bf93147cfd79_11 "法制审核" "未列事项" = false := by decide
example : listedPair_bf93147cfd79_11 "未列对象" "执法文书" = false := by decide

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十四条（节选）　对行政执法资格和证件管理制度执行情况进行监督，主要包括行政执法人员资格考试和取得行政执法证件；
机构职责、服务范围及款项承担
-/
-- 核对原文第一组监督事项。第一项取「行政执法资格和证件管理」这类主体或条件，第二项取「资格考试」这类对应事项。
def listedPair_bf93147cfd79_14 (scope item : String) : Bool :=
  (["行政执法资格和证件管理"] : List String).contains scope && (["资格考试", "取得行政执法证件"] : List String).contains item
theorem rule_bf93147cfd79_14 (s i : String) :
    listedPair_bf93147cfd79_14 s i = true ↔ s ∈ (["行政执法资格和证件管理"] : List String) ∧ i ∈ (["资格考试", "取得行政执法证件"] : List String) := by
  simp only [listedPair_bf93147cfd79_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bf93147cfd79_14 "行政执法资格和证件管理" "资格考试" = true := by decide
example : listedPair_bf93147cfd79_14 "行政执法资格和证件管理" "取得行政执法证件" = true := by decide
example : listedPair_bf93147cfd79_14 "行政执法资格和证件管理" "未列事项" = false := by decide
example : listedPair_bf93147cfd79_14 "未列对象" "取得行政执法证件" = false := by decide

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第二十三条（节选）　城市防洪实行市长负责制。
机构职责、服务范围及款项承担
-/
-- 核对防洪事务实行的责任制度。第一项取「城市防洪」这类主体或条件，第二项取「市长负责制」这类对应事项。
def listedPair_b7f3355d82a7_23 (scope item : String) : Bool :=
  (["城市防洪"] : List String).contains scope && (["市长负责制"] : List String).contains item
theorem rule_b7f3355d82a7_23 (s i : String) :
    listedPair_b7f3355d82a7_23 s i = true ↔ s ∈ (["城市防洪"] : List String) ∧ i ∈ (["市长负责制"] : List String) := by
  simp only [listedPair_b7f3355d82a7_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_b7f3355d82a7_23 "城市防洪" "市长负责制" = true := by decide
example : listedPair_b7f3355d82a7_23 "城市防洪" "市长负责制" = true := by decide
example : listedPair_b7f3355d82a7_23 "城市防洪" "未列事项" = false := by decide
example : listedPair_b7f3355d82a7_23 "未列对象" "市长负责制" = false := by decide

end LocalLaw.Supplement
