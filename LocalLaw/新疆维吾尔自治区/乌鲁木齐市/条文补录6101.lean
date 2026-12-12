import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第二十七条（节选）　城乡规划主管部门在办理建设工程规划许可申请时，应当对下列内容进行审查：（一）工程性质、规模、标高、体量、体型、高度、朝向、间距、建筑密度、容积率、建筑色彩和风格等；（二）各类管道走向、坐标和标高、道路宽度、等级、交叉口与横断面设计、附属设施等；
列举前两项分别核对
-/
def check_4c38efe96492_27 : Rule :=
  ⟨"城乡规划主管部门在办理建设工程规划许可申请时，应当对下列内容进行审查", .must, "工程性质、规模、标高、体量、体型、高度、朝向、间距、建筑密度、容积率、建筑色彩和风格等", "各类管道走向、坐标和标高、道路宽度、等级、交叉口与横断面设计、附属设施等"⟩
theorem rule_4c38efe96492_27 (e : Evidence) (i : Position) :
    review check_4c38efe96492_27 e i = .fulfilled ↔
    e.applies check_4c38efe96492_27 i (words check_4c38efe96492_27 i) = .yes ∧
    e.fact check_4c38efe96492_27 i (words check_4c38efe96492_27 i) = .yes :=
  positive_iff check_4c38efe96492_27 e i
example : tests check_4c38efe96492_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第三条（节选）　本条例所称户外广告设施包括：（一）利用公共或者非公共场地及其空间、建（构）筑物以及公共交通工具，设置的电子显示屏、电子翻板装置、展示牌、霓虹灯、灯箱、模型等户外商业、公益广告设施；（二）企、事业单位和个体工商户设置的与其注册登记名称相符的标牌、匾额、指示牌等户外招牌广告设施。
列举前两项归类核对
-/
def check_b8a3b682fcd5_3 : Rule :=
  ⟨"本条例所称户外广告设施包括", .member, "利用公共或者非公共场地及其空间、建（构）筑物以及公共交通工具，设置的电子显示屏、电子翻板装置、展示牌、霓虹灯、灯箱、模型等户外商业、公益广告设施", "企、事业单位和个体工商户设置的与其注册登记名称相符的标牌、匾额、指示牌等户外招牌广告设施"⟩
theorem rule_b8a3b682fcd5_3 (e : Evidence) (i : Position) :
    review check_b8a3b682fcd5_3 e i = .listed ↔
    e.applies check_b8a3b682fcd5_3 i (words check_b8a3b682fcd5_3 i) = .yes ∧
    e.fact check_b8a3b682fcd5_3 i (words check_b8a3b682fcd5_3 i) = .yes :=
  positive_iff check_b8a3b682fcd5_3 e i
example : tests check_b8a3b682fcd5_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第八条（节选）　下列政务信息应当向社会公开：（一）地方性法规、规章和其他规范性文件、政策措施；（二）国民经济和社会发展规划、计划和政府预算；
列举前两项分别核对
-/
def check_55bb1cc815a9_8 : Rule :=
  ⟨"下列政务信息应当向社会公开", .must, "地方性法规、规章和其他规范性文件、政策措施", "国民经济和社会发展规划、计划和政府预算"⟩
theorem rule_55bb1cc815a9_8 (e : Evidence) (i : Position) :
    review check_55bb1cc815a9_8 e i = .fulfilled ↔
    e.applies check_55bb1cc815a9_8 i (words check_55bb1cc815a9_8 i) = .yes ∧
    e.fact check_55bb1cc815a9_8 i (words check_55bb1cc815a9_8 i) = .yes :=
  positive_iff check_55bb1cc815a9_8 e i
example : tests check_55bb1cc815a9_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第四十条（节选）　收费核查表应当包括以下内容：（一）收费部门；（二）收费项目和范围；
列举前两项分别核对
-/
def check_55bb1cc815a9_40 : Rule :=
  ⟨"收费核查表应当包括以下内容", .must, "收费部门", "收费项目和范围"⟩
theorem rule_55bb1cc815a9_40 (e : Evidence) (i : Position) :
    review check_55bb1cc815a9_40 e i = .fulfilled ↔
    e.applies check_55bb1cc815a9_40 i (words check_55bb1cc815a9_40 i) = .yes ∧
    e.fact check_55bb1cc815a9_40 i (words check_55bb1cc815a9_40 i) = .yes :=
  positive_iff check_55bb1cc815a9_40 e i
example : tests check_55bb1cc815a9_40 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十三条（节选）　城市轨道交通规划线路安全保护区包括：（一）地面线、高架线、地下线、过渡线线路方案中线为基线，每侧三十米内；（二）车站轮廓线（出入口、风亭）外侧三十五米内；
列举前两项归类核对
-/
def check_5c8ff840c3c6_13 : Rule :=
  ⟨"城市轨道交通规划线路安全保护区包括", .member, "地面线、高架线、地下线、过渡线线路方案中线为基线，每侧三十米内", "车站轮廓线（出入口、风亭）外侧三十五米内"⟩
theorem rule_5c8ff840c3c6_13 (e : Evidence) (i : Position) :
    review check_5c8ff840c3c6_13 e i = .listed ↔
    e.applies check_5c8ff840c3c6_13 i (words check_5c8ff840c3c6_13 i) = .yes ∧
    e.fact check_5c8ff840c3c6_13 i (words check_5c8ff840c3c6_13 i) = .yes :=
  positive_iff check_5c8ff840c3c6_13 e i
example : tests check_5c8ff840c3c6_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第十一条（节选）　管委会行使以下职权：（一）贯彻执行法律、法规和规章，制定和实施高新区有关管理规定；（二）编制高新区中长期开发建设和科技、经济发展规划，经审批后组织实施；
列举前两项归类核对
-/
def check_e0ec2a3c178f_11 : Rule :=
  ⟨"管委会行使以下职权", .member, "贯彻执行法律、法规和规章，制定和实施高新区有关管理规定", "编制高新区中长期开发建设和科技、经济发展规划，经审批后组织实施"⟩
theorem rule_e0ec2a3c178f_11 (e : Evidence) (i : Position) :
    review check_e0ec2a3c178f_11 e i = .listed ↔
    e.applies check_e0ec2a3c178f_11 i (words check_e0ec2a3c178f_11 i) = .yes ∧
    e.fact check_e0ec2a3c178f_11 i (words check_e0ec2a3c178f_11 i) = .yes :=
  positive_iff check_e0ec2a3c178f_11 e i
example : tests check_e0ec2a3c178f_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
