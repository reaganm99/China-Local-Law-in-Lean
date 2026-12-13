import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三条（节选）　自贸试验区以制度创新为核心，以可复制可推广为基本要求，主动服务国家开放战略，打造先进制造业集群、联通长江经济带和粤港澳大湾区的国际投资贸易走廊、中非经贸深度合作先行区和内陆地区改革开放新高地，努力建成贸易投资便利、产业布局优化、金融服务完善、监管安全高效、辐射带动作用突出的高标准高质量自由贸易园区。
地方服务对象、资金分配和明列政策事项
-/
-- 只核对园区发展目标。第一项取「自贸试验区」这类主体或条件，第二项取「贸易投资便利」这类对应事项。
def listedPair_d2f6b02d9abf_3 (scope item : String) : Bool :=
  (["自贸试验区"] : List String).contains scope && (["贸易投资便利", "产业布局优化", "金融服务完善", "监管安全高效", "辐射带动作用突出"] : List String).contains item
theorem rule_d2f6b02d9abf_3 (s i : String) :
    listedPair_d2f6b02d9abf_3 s i = true ↔ s ∈ (["自贸试验区"] : List String) ∧ i ∈ (["贸易投资便利", "产业布局优化", "金融服务完善", "监管安全高效", "辐射带动作用突出"] : List String) := by
  simp only [listedPair_d2f6b02d9abf_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d2f6b02d9abf_3 "自贸试验区" "贸易投资便利" = true := by decide
example : listedPair_d2f6b02d9abf_3 "自贸试验区" "辐射带动作用突出" = true := by decide
example : listedPair_d2f6b02d9abf_3 "自贸试验区" "未列事项" = false := by decide
example : listedPair_d2f6b02d9abf_3 "未列对象" "辐射带动作用突出" = false := by decide

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第十三条（节选）　片区所在市人民政府承担自贸试验区片区建设发展主体责任，加强政策、资金、组织、人才等保障，推进自贸试验区改革创新。
地方服务对象、资金分配和明列政策事项
-/
-- 片区建设发展主体责任中的保障事项。第一项取「片区所在市人民政府」这类主体或条件，第二项取「政策」这类对应事项。
def listedPair_d2f6b02d9abf_13 (scope item : String) : Bool :=
  (["片区所在市人民政府"] : List String).contains scope && (["政策", "资金", "组织", "人才"] : List String).contains item
theorem rule_d2f6b02d9abf_13 (s i : String) :
    listedPair_d2f6b02d9abf_13 s i = true ↔ s ∈ (["片区所在市人民政府"] : List String) ∧ i ∈ (["政策", "资金", "组织", "人才"] : List String) := by
  simp only [listedPair_d2f6b02d9abf_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d2f6b02d9abf_13 "片区所在市人民政府" "政策" = true := by decide
example : listedPair_d2f6b02d9abf_13 "片区所在市人民政府" "人才" = true := by decide
example : listedPair_d2f6b02d9abf_13 "片区所在市人民政府" "未列事项" = false := by decide
example : listedPair_d2f6b02d9abf_13 "未列对象" "人才" = false := by decide

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十四条（节选）　加强与长江经济带协同发展，积极对接粤港澳大湾区建设，参与内地与香港、澳门建立更紧密经贸关系的安排合作，实现市场一体、标准互认、政策协调、规则对接，打造国际投资贸易走廊。
地方服务对象、资金分配和明列政策事项
-/
-- 限内地与港澳的经贸合作领域。第一项取「香港」这类主体或条件，第二项取「更紧密经贸关系」这类对应事项。
def listedPair_d2f6b02d9abf_34 (scope item : String) : Bool :=
  (["香港", "澳门"] : List String).contains scope && (["更紧密经贸关系"] : List String).contains item
theorem rule_d2f6b02d9abf_34 (s i : String) :
    listedPair_d2f6b02d9abf_34 s i = true ↔ s ∈ (["香港", "澳门"] : List String) ∧ i ∈ (["更紧密经贸关系"] : List String) := by
  simp only [listedPair_d2f6b02d9abf_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_d2f6b02d9abf_34 "香港" "更紧密经贸关系" = true := by decide
example : listedPair_d2f6b02d9abf_34 "澳门" "更紧密经贸关系" = true := by decide
example : listedPair_d2f6b02d9abf_34 "香港" "未列事项" = false := by decide
example : listedPair_d2f6b02d9abf_34 "未列对象" "更紧密经贸关系" = false := by decide

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第二十二条（节选）　拖拉机、联合收割机以及其他以动力装置驱动或者牵引上道路行驶的农业机械实行牌证管理，其他涉及人身安全的农业机械实行登记管理。
地方服务对象、资金分配和明列政策事项
-/
-- 限上道路行驶的明列农机所涉管理要求。第一项取「拖拉机」这类主体或条件，第二项取「牌证」这类对应事项。
def listedPair_45a90e957fdf_22 (scope item : String) : Bool :=
  (["拖拉机", "联合收割机"] : List String).contains scope && (["牌证"] : List String).contains item
theorem rule_45a90e957fdf_22 (s i : String) :
    listedPair_45a90e957fdf_22 s i = true ↔ s ∈ (["拖拉机", "联合收割机"] : List String) ∧ i ∈ (["牌证"] : List String) := by
  simp only [listedPair_45a90e957fdf_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_45a90e957fdf_22 "拖拉机" "牌证" = true := by decide
example : listedPair_45a90e957fdf_22 "联合收割机" "牌证" = true := by decide
example : listedPair_45a90e957fdf_22 "拖拉机" "未列事项" = false := by decide
example : listedPair_45a90e957fdf_22 "未列对象" "牌证" = false := by decide

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第十二条（节选）　公安派出所按照国务院公安部门的规定，开展消防宣传教育和日常消防监督检查。
地方服务对象、资金分配和明列政策事项
-/
-- 按照原文所引规定开展的职责任务类型。第一项取「公安派出所」这类主体或条件，第二项取「消防宣传教育」这类对应事项。
def listedPair_043552042f00_12 (scope item : String) : Bool :=
  (["公安派出所"] : List String).contains scope && (["消防宣传教育", "日常消防监督检查"] : List String).contains item
theorem rule_043552042f00_12 (s i : String) :
    listedPair_043552042f00_12 s i = true ↔ s ∈ (["公安派出所"] : List String) ∧ i ∈ (["消防宣传教育", "日常消防监督检查"] : List String) := by
  simp only [listedPair_043552042f00_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_043552042f00_12 "公安派出所" "消防宣传教育" = true := by decide
example : listedPair_043552042f00_12 "公安派出所" "日常消防监督检查" = true := by decide
example : listedPair_043552042f00_12 "公安派出所" "未列事项" = false := by decide
example : listedPair_043552042f00_12 "未列对象" "日常消防监督检查" = false := by decide

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十条（节选）　保修阶段可以委托监理单位参与的主要内容：1.工程质量状况检查；
地方服务对象、资金分配和明列政策事项
-/
-- 限可委托监理单位参与的第一项。第一项取「保修阶段」这类主体或条件，第二项取「工程质量状况检查」这类对应事项。
def listedPair_abcd02e455d4_20 (scope item : String) : Bool :=
  (["保修阶段"] : List String).contains scope && (["工程质量状况检查"] : List String).contains item
theorem rule_abcd02e455d4_20 (s i : String) :
    listedPair_abcd02e455d4_20 s i = true ↔ s ∈ (["保修阶段"] : List String) ∧ i ∈ (["工程质量状况检查"] : List String) := by
  simp only [listedPair_abcd02e455d4_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_abcd02e455d4_20 "保修阶段" "工程质量状况检查" = true := by decide
example : listedPair_abcd02e455d4_20 "保修阶段" "工程质量状况检查" = true := by decide
example : listedPair_abcd02e455d4_20 "保修阶段" "未列事项" = false := by decide
example : listedPair_abcd02e455d4_20 "未列对象" "工程质量状况检查" = false := by decide

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第八条（节选）　科协在青少年学生中开展学科竞赛、科技夏令营等课外科技活动，提高青少年学生的思维能力、实践能力和创造能力。
地方服务对象、资金分配和明列政策事项
-/
-- 科协组织开展的课外科技活动。第一项取「青少年学生」这类主体或条件，第二项取「学科竞赛」这类对应事项。
def listedPair_fd3023166bb4_8 (scope item : String) : Bool :=
  (["青少年学生"] : List String).contains scope && (["学科竞赛", "科技夏令营"] : List String).contains item
theorem rule_fd3023166bb4_8 (s i : String) :
    listedPair_fd3023166bb4_8 s i = true ↔ s ∈ (["青少年学生"] : List String) ∧ i ∈ (["学科竞赛", "科技夏令营"] : List String) := by
  simp only [listedPair_fd3023166bb4_8, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fd3023166bb4_8 "青少年学生" "学科竞赛" = true := by decide
example : listedPair_fd3023166bb4_8 "青少年学生" "科技夏令营" = true := by decide
example : listedPair_fd3023166bb4_8 "青少年学生" "未列事项" = false := by decide
example : listedPair_fd3023166bb4_8 "未列对象" "科技夏令营" = false := by decide

end LocalLaw.Supplement
