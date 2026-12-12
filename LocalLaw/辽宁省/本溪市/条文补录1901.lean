import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第九条（节选）　鼓励金融机构根据国家产业政策和信贷政策，为中小企业提供优质高效的信贷服务。
政策表述与事项
-/
def check_3f46e00aabba_9 : Rule := ⟨"", [.encourage], .none, "金融机构根据国家产业政策和信贷政策，为中小企业提供优质高效的信贷服务"⟩
theorem rule_3f46e00aabba_9 (e : Evidence) (cs : List Claim) :
    review check_3f46e00aabba_9 e cs = .matchesText ↔ applies check_3f46e00aabba_9 e cs :=
  matches_iff check_3f46e00aabba_9 e cs
example : tests check_3f46e00aabba_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十二条（节选）　引导和支持创办科技型、创业型和劳动密集型中小企业。
政策表述与事项
-/
def check_3f46e00aabba_12 : Rule := ⟨"", [.guide, .support], .none, "创办科技型、创业型和劳动密集型中小企业"⟩
theorem rule_3f46e00aabba_12 (e : Evidence) (cs : List Claim) :
    review check_3f46e00aabba_12 e cs = .matchesText ↔ applies check_3f46e00aabba_12 e cs :=
  matches_iff check_3f46e00aabba_12 e cs
example : tests check_3f46e00aabba_12 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第十九条（节选）　支持产业集群内具备自主研发能力的企业，设立或带动其他中小企业建立共性技术研发机构或技术联盟，提高产业集群整体研发水平。
政策表述与事项
-/
def check_3f46e00aabba_19 : Rule := ⟨"", [.support], .none, "产业集群内具备自主研发能力的企业，设立或带动其他中小企业建立共性技术研发机构或技术联盟，提高产业集群整体研发水平"⟩
theorem rule_3f46e00aabba_19 (e : Evidence) (cs : List Claim) :
    review check_3f46e00aabba_19 e cs = .matchesText ↔ applies check_3f46e00aabba_19 e cs :=
  matches_iff check_3f46e00aabba_19 e cs
example : tests check_3f46e00aabba_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十条（节选）　支持中小企业利用新技术、新工艺、新设备、新材料等进行技术改造，技术改造项目发生金融贷款的，按相关规定给予贷款贴息。
政策表述与事项
-/
def check_3f46e00aabba_20 : Rule := ⟨"", [.support], .none, "中小企业利用新技术、新工艺、新设备、新材料等进行技术改造，技术改造项目发生金融贷款的，按相关规定给予贷款贴息"⟩
theorem rule_3f46e00aabba_20 (e : Evidence) (cs : List Claim) :
    review check_3f46e00aabba_20 e cs = .matchesText ↔ applies check_3f46e00aabba_20 e cs :=
  matches_iff check_3f46e00aabba_20 e cs
example : tests check_3f46e00aabba_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十四条（节选）　引导中小企业采用国际先进标准，提高产品质量，增强应对技术性贸易措施的能力。
政策表述与事项
-/
def check_3f46e00aabba_24 : Rule := ⟨"", [.guide], .none, "中小企业采用国际先进标准，提高产品质量，增强应对技术性贸易措施的能力"⟩
theorem rule_3f46e00aabba_24 (e : Evidence) (cs : List Claim) :
    review check_3f46e00aabba_24 e cs = .matchesText ↔ applies check_3f46e00aabba_24 e cs :=
  matches_iff check_3f46e00aabba_24 e cs
example : tests check_3f46e00aabba_24 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第二十七条（节选）　支持社会力量建立行业协会、商会、促进会等各类社会中介服务机构，为中小企业提供各种形式的服务。
政策表述与事项
-/
def check_3f46e00aabba_27 : Rule := ⟨"", [.support], .none, "社会力量建立行业协会、商会、促进会等各类社会中介服务机构，为中小企业提供各种形式的服务"⟩
theorem rule_3f46e00aabba_27 (e : Evidence) (cs : List Claim) :
    review check_3f46e00aabba_27 e cs = .matchesText ↔ applies check_3f46e00aabba_27 e cs :=
  matches_iff check_3f46e00aabba_27 e cs
example : tests check_3f46e00aabba_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee16512dde
原文节选
第三十二条（节选）　鼓励高级管理人员、专业科技人员、高校毕业生到中小企业工作，为中小企业人才交流创造良好条件。
政策表述与事项
-/
def check_3f46e00aabba_32 : Rule := ⟨"", [.encourage], .none, "高级管理人员、专业科技人员、高校毕业生到中小企业工作，为中小企业人才交流创造良好条件"⟩
theorem rule_3f46e00aabba_32 (e : Evidence) (cs : List Claim) :
    review check_3f46e00aabba_32 e cs = .matchesText ↔ applies check_3f46e00aabba_32 e cs :=
  matches_iff check_3f46e00aabba_32 e cs
example : tests check_3f46e00aabba_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第六条（节选）　鼓励国内外投资者投资建设城市供水设施，从事城市供水经营活动。
政策表述与事项
-/
def check_2e50890532d3_6 : Rule := ⟨"", [.encourage], .none, "国内外投资者投资建设城市供水设施，从事城市供水经营活动"⟩
theorem rule_2e50890532d3_6 (e : Evidence) (cs : List Claim) :
    review check_2e50890532d3_6 e cs = .matchesText ↔ applies check_2e50890532d3_6 e cs :=
  matches_iff check_2e50890532d3_6 e cs
example : tests check_2e50890532d3_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886fce57eb1946
原文节选
第二十九条（节选）　鼓励兴办环境卫生服务企业，推行环境卫生服务专业化、市场化。
政策表述与事项
-/
def check_706c2240a204_29 : Rule := ⟨"", [.encourage], .none, "兴办环境卫生服务企业，推行环境卫生服务专业化、市场化"⟩
theorem rule_706c2240a204_29 (e : Evidence) (cs : List Claim) :
    review check_706c2240a204_29 e cs = .matchesText ↔ applies check_706c2240a204_29 e cs :=
  matches_iff check_706c2240a204_29 e cs
example : tests check_706c2240a204_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市太子河景区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175975d94e76172
原文节选
第七条（节选）　鼓励自然人、法人和其他组织参与或者投资景区建设，科学开发利用景区水域岸线空间资源。
政策表述与事项
-/
def check_a96037fe70b4_7 : Rule := ⟨"", [.encourage], .none, "自然人、法人和其他组织参与或者投资景区建设，科学开发利用景区水域岸线空间资源"⟩
theorem rule_a96037fe70b4_7 (e : Evidence) (cs : List Claim) :
    review check_a96037fe70b4_7 e cs = .matchesText ↔ applies check_a96037fe70b4_7 e cs :=
  matches_iff check_a96037fe70b4_7 e cs
example : tests check_a96037fe70b4_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第十四条（节选）　鼓励前期物业服务企业提前介入项目开发建设，并对项目的规划设计、设施配套、施工安装、房屋交付、工程质量、设备运行管理等事项提出与物业管理有关的建议。
政策表述与事项
-/
def check_aebbb4524b01_14 : Rule := ⟨"", [.encourage], .none, "前期物业服务企业提前介入项目开发建设，并对项目的规划设计、设施配套、施工安装、房屋交付、工程质量、设备运行管理等事项提出与物业管理有关的建议"⟩
theorem rule_aebbb4524b01_14 (e : Evidence) (cs : List Claim) :
    review check_aebbb4524b01_14 e cs = .matchesText ↔ applies check_aebbb4524b01_14 e cs :=
  matches_iff check_aebbb4524b01_14 e cs
example : tests check_aebbb4524b01_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市生态立市条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c8d9b7590e07
原文节选
第四十条（节选）　倡导公共交通出行，完善城市公共交通体系，规划施行公交专用车道，提升使用效率。
政策表述与事项
-/
def check_bc8565d3c73d_40 : Rule := ⟨"", [.advocate], .none, "公共交通出行，完善城市公共交通体系，规划施行公交专用车道，提升使用效率"⟩
theorem rule_bc8565d3c73d_40 (e : Evidence) (cs : List Claim) :
    review check_bc8565d3c73d_40 e cs = .matchesText ↔ applies check_bc8565d3c73d_40 e cs :=
  matches_iff check_bc8565d3c73d_40 e cs
example : tests check_bc8565d3c73d_40 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130181145476af196a
原文节选
第二十三条（节选）　鼓励和引导各类市场主体参与生活垃圾源头减量和分类投放、收集、运输、处置以及资源化利用等活动。
政策表述与事项
-/
def check_b347e2929cd9_23 : Rule := ⟨"", [.encourage, .guide], .none, "各类市场主体参与生活垃圾源头减量和分类投放、收集、运输、处置以及资源化利用等活动"⟩
theorem rule_b347e2929cd9_23 (e : Evidence) (cs : List Claim) :
    review check_b347e2929cd9_23 e cs = .matchesText ↔ applies check_b347e2929cd9_23 e cs :=
  matches_iff check_b347e2929cd9_23 e cs
example : tests check_b347e2929cd9_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第五条（节选）　支持科学技术工作者从事创造性的劳动，保护知识产权，普及科学技术知识，提高全市公民的科学文化水平。
政策表述与事项
-/
def check_01507dc4aa16_5 : Rule := ⟨"", [.support], .none, "科学技术工作者从事创造性的劳动，保护知识产权，普及科学技术知识，提高全市公民的科学文化水平"⟩
theorem rule_01507dc4aa16_5 (e : Evidence) (cs : List Claim) :
    review check_01507dc4aa16_5 e cs = .matchesText ↔ applies check_01507dc4aa16_5 e cs :=
  matches_iff check_01507dc4aa16_5 e cs
example : tests check_01507dc4aa16_5 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第二十四条（节选）　鼓励和支持科研单位、大专院校、企事业单位、社会团体和科学技术人员到农村建立科学试验、示范推广基地，为农村和乡镇企业开发新产品。
政策表述与事项
-/
def check_01507dc4aa16_24 : Rule := ⟨"", [.encourage, .support], .none, "科研单位、大专院校、企事业单位、社会团体和科学技术人员到农村建立科学试验、示范推广基地，为农村和乡镇企业开发新产品"⟩
theorem rule_01507dc4aa16_24 (e : Evidence) (cs : List Claim) :
    review check_01507dc4aa16_24 e cs = .matchesText ↔ applies check_01507dc4aa16_24 e cs :=
  matches_iff check_01507dc4aa16_24 e cs
example : tests check_01507dc4aa16_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第三十三条（节选）　鼓励国内外组织和个人，采用不同形式资助我市科学研究和技术开发。
政策表述与事项
-/
def check_01507dc4aa16_33 : Rule := ⟨"", [.encourage], .none, "国内外组织和个人，采用不同形式资助我市科学研究和技术开发"⟩
theorem rule_01507dc4aa16_33 (e : Evidence) (cs : List Claim) :
    review check_01507dc4aa16_33 e cs = .matchesText ↔ applies check_01507dc4aa16_33 e cs :=
  matches_iff check_01507dc4aa16_33 e cs
example : tests check_01507dc4aa16_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪市观音阁水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1acb0172a0f5c2600205
原文节选
第三十条（节选）　鼓励饮用水水源二级保护区和准保护区内的企业，以及运输危险品的船舶、车辆投保有关环境污染责任保险。
政策表述与事项
-/
def check_ddc9b75de941_30 : Rule := ⟨"", [.encourage], .none, "饮用水水源二级保护区和准保护区内的企业，以及运输危险品的船舶、车辆投保有关环境污染责任保险"⟩
theorem rule_ddc9b75de941_30 (e : Evidence) (cs : List Claim) :
    review check_ddc9b75de941_30 e cs = .matchesText ↔ applies check_ddc9b75de941_30 e cs :=
  matches_iff check_ddc9b75de941_30 e cs
example : tests check_ddc9b75de941_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第十条（节选）　鼓励社会资本参与本溪湖工业遗产群的保护利用项目，收益应优先用于文物保护，具体办法由市人民政府确定。
政策表述与事项
-/
def check_316188302870_10 : Rule := ⟨"", [.encourage], .none, "社会资本参与本溪湖工业遗产群的保护利用项目，收益应优先用于文物保护，具体办法由市人民政府确定"⟩
theorem rule_316188302870_10 (e : Evidence) (cs : List Claim) :
    review check_316188302870_10 e cs = .matchesText ↔ applies check_316188302870_10 e cs :=
  matches_iff check_316188302870_10 e cs
example : tests check_316188302870_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
