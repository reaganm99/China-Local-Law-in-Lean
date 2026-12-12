import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第九条（节选）　市人民政府立法规划草案、立法计划草案中涉及的地方性法规项目，应当与常务委员会立法规划、立法工作计划保持一致。
一致关系核对
-/
def check_0230585ca992_9 : Rule := ⟨"市人民政府立法规划草案、立法计划草案中涉及的地方性法规项目，", .relation, "与", "常务委员会立法规划、立法工作计划", "保持一致"⟩
theorem rule_0230585ca992_9 (e : Evidence) :
    review check_0230585ca992_9 e = .met ↔ fulfilled check_0230585ca992_9 e :=
  met_iff check_0230585ca992_9 e
example : tests check_0230585ca992_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第十二条（节选）　公共厕所、垃圾箱、园灯、园椅、健身器材等，应当按照公园设计规范设置。
遵照依据核对
-/
def check_216f9cbd1eb5_12 : Rule := ⟨"公共厕所、垃圾箱、园灯、园椅、健身器材等，", .source, "按照", "公园设计", "规范设置"⟩
theorem rule_216f9cbd1eb5_12 (e : Evidence) :
    review check_216f9cbd1eb5_12 e = .met ↔ fulfilled check_216f9cbd1eb5_12 e :=
  met_iff check_216f9cbd1eb5_12 e
example : tests check_216f9cbd1eb5_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十三条（节选）　工业企业应当按照国家和自治区规定，对列入淘汰类的工艺、设备和产品，
遵照依据核对
-/
def check_cf4631e12b72_13 : Rule := ⟨"工业企业", .source, "按照", "国家和自治区规定", "对列入淘汰类的工艺、设备和产品"⟩
theorem rule_cf4631e12b72_13 (e : Evidence) :
    review check_cf4631e12b72_13 e = .met ↔ fulfilled check_cf4631e12b72_13 e :=
  met_iff check_cf4631e12b72_13 e
example : tests check_cf4631e12b72_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第十八条（节选）　易产生粉尘及气态污染物的工业企业，应当采取集中收集处理等措施，严格控制粉尘和气态污染物的排放。
明示途径核对
-/
def check_cf4631e12b72_18 : Rule := ⟨"易产生粉尘及气态污染物的工业企业，", .means, "采取", "集中收集处理等措施", "严格控制粉尘和气态污染物的排放"⟩
theorem rule_cf4631e12b72_18 (e : Evidence) :
    review check_cf4631e12b72_18 e = .met ↔ fulfilled check_cf4631e12b72_18 e :=
  met_iff check_cf4631e12b72_18 e
example : tests check_cf4631e12b72_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石嘴山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ef79cc7e13
原文节选
第二十三条（节选）　工业遗产的利用，应当与城市发展相结合，
结合关系核对
-/
def check_5d52a1278cf9_23 : Rule := ⟨"工业遗产的利用，", .relation, "与", "城市发展", "相结合"⟩
theorem rule_5d52a1278cf9_23 (e : Evidence) :
    review check_5d52a1278cf9_23 e = .met ↔ fulfilled check_5d52a1278cf9_23 e :=
  met_iff check_5d52a1278cf9_23 e
example : tests check_5d52a1278cf9_23 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十二条（节选）　道路两侧的公共设施应当与该区域建筑特点相协调，
协调关系核对
-/
def check_049b5ff1637b_22 : Rule := ⟨"道路两侧的公共设施", .relation, "与", "该区域建筑特点", "相协调"⟩
theorem rule_049b5ff1637b_22 (e : Evidence) :
    review check_049b5ff1637b_22 e = .met ↔ fulfilled check_049b5ff1637b_22 e :=
  met_iff check_049b5ff1637b_22 e
example : tests check_049b5ff1637b_22 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第四十条（节选）　所有产生垃圾的单位、个人应当按照规定标准缴纳城市垃圾处理费。
遵照依据核对
-/
def check_049b5ff1637b_40 : Rule := ⟨"所有产生垃圾的单位、个人", .source, "按照", "规定标准", "缴纳城市垃圾处理费"⟩
theorem rule_049b5ff1637b_40 (e : Evidence) :
    review check_049b5ff1637b_40 e = .met ↔ fulfilled check_049b5ff1637b_40 e :=
  met_iff check_049b5ff1637b_40 e
example : tests check_049b5ff1637b_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第二十三条（节选）　市、县（区）人民政府自然资源、住房和城乡建设等主管部门应当根据国土空间规划，严格控制饮用水水源保护区内的规划用地和项目建设。
遵照依据核对
-/
def check_ee218804171f_23 : Rule := ⟨"市、县（区）人民政府自然资源、住房和城乡建设等主管部门", .source, "根据", "国土空间规划", "严格控制饮用水水源保护区内的规划用地和项目建设"⟩
theorem rule_ee218804171f_23 (e : Evidence) :
    review check_ee218804171f_23 e = .met ↔ fulfilled check_ee218804171f_23 e :=
  met_iff check_ee218804171f_23 e
example : tests check_ee218804171f_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
