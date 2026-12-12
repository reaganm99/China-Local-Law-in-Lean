import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第六条（节选）　市城市管理执法部门负责公共停车场和专用停车场的监督管理工作。
直接负责事项
-/
def check_ba7e7447f6be_6 : Rule := ⟨.direct, "市城市管理执法部门", "公共停车场和专用停车场的监督管理工作"⟩
theorem rule_ba7e7447f6be_6 (x : Record) :
    assess check_ba7e7447f6be_6 x = .missing ↔
      x.inScope check_ba7e7447f6be_6.office check_ba7e7447f6be_6.matter = .yes ∧
      allocation check_ba7e7447f6be_6 x = .yes ∧ x.performed check_ba7e7447f6be_6.office check_ba7e7447f6be_6.matter = .no :=
  missing_iff _ _
example : tests check_ba7e7447f6be_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第三条（节选）　市、县（区）人民政府负责组织领导和统筹协调本行政区域内农贸市场的规划、建设、监督管理工作。
直接负责事项
-/
def check_70c63090629f_3 : Rule := ⟨.direct, "市、县（区）人民政府", "组织领导和统筹协调本行政区域内农贸市场的规划、建设、监督管理工作"⟩
theorem rule_70c63090629f_3 (x : Record) :
    assess check_70c63090629f_3 x = .missing ↔
      x.inScope check_70c63090629f_3.office check_70c63090629f_3.matter = .yes ∧
      allocation check_70c63090629f_3 x = .yes ∧ x.performed check_70c63090629f_3.office check_70c63090629f_3.matter = .no :=
  missing_iff _ _
example : tests check_70c63090629f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第四条（节选）　城市管理部门负责农贸市场内以及周边市容与环境卫生的监督管理工作。
直接负责事项
-/
def check_70c63090629f_4 : Rule := ⟨.direct, "城市管理部门", "农贸市场内以及周边市容与环境卫生的监督管理工作"⟩
theorem rule_70c63090629f_4 (x : Record) :
    assess check_70c63090629f_4 x = .missing ↔
      x.inScope check_70c63090629f_4.office check_70c63090629f_4.matter = .yes ∧
      allocation check_70c63090629f_4 x = .yes ∧ x.performed check_70c63090629f_4.office check_70c63090629f_4.matter = .no :=
  missing_iff _ _
example : tests check_70c63090629f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第六条（节选）　发展和改革、财政、自然资源、应急管理、城市管理等部门应当按照各自职责，共同做好历史文化街区和历史建筑的保护管理工作。
职责分工事项
-/
def check_cea88217bc4f_6 : Rule := ⟨.allocated, "发展和改革、财政、自然资源、应急管理、城市管理等部门", "共同做好历史文化街区和历史建筑的保护管理工作"⟩
theorem rule_cea88217bc4f_6 (x : Record) :
    assess check_cea88217bc4f_6 x = .missing ↔
      x.inScope check_cea88217bc4f_6.office check_cea88217bc4f_6.matter = .yes ∧
      allocation check_cea88217bc4f_6 x = .yes ∧ x.performed check_cea88217bc4f_6.office check_cea88217bc4f_6.matter = .no :=
  missing_iff _ _
example : tests check_cea88217bc4f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第四条（节选）　农业农村主管部门负责犬只免疫、疫病监测等工作。
直接负责事项
-/
def check_70207eab974d_4 : Rule := ⟨.direct, "农业农村主管部门", "犬只免疫、疫病监测等工作"⟩
theorem rule_70207eab974d_4 (x : Record) :
    assess check_70207eab974d_4 x = .missing ↔
      x.inScope check_70207eab974d_4.office check_70207eab974d_4.matter = .yes ∧
      allocation check_70207eab974d_4 x = .yes ∧ x.performed check_70207eab974d_4.office check_70207eab974d_4.matter = .no :=
  missing_iff _ _
example : tests check_70207eab974d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第六条（节选）　城市管理主管部门负责统筹协调地下管线的建设、运行、维护等监督管理工作。
直接负责事项
-/
def check_aff1c7d77bbf_6 : Rule := ⟨.direct, "城市管理主管部门", "统筹协调地下管线的建设、运行、维护等监督管理工作"⟩
theorem rule_aff1c7d77bbf_6 (x : Record) :
    assess check_aff1c7d77bbf_6 x = .missing ↔
      x.inScope check_aff1c7d77bbf_6.office check_aff1c7d77bbf_6.matter = .yes ∧
      allocation check_aff1c7d77bbf_6 x = .yes ∧ x.performed check_aff1c7d77bbf_6.office check_aff1c7d77bbf_6.matter = .no :=
  missing_iff _ _
example : tests check_aff1c7d77bbf_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第五条（节选）　市、县（区）人民政府城市管理主管部门负责户外广告设置的监督管理工作。
直接负责事项
-/
def check_dbce7bd39cdd_5 : Rule := ⟨.direct, "市、县（区）人民政府城市管理主管部门", "户外广告设置的监督管理工作"⟩
theorem rule_dbce7bd39cdd_5 (x : Record) :
    assess check_dbce7bd39cdd_5 x = .missing ↔
      x.inScope check_dbce7bd39cdd_5.office check_dbce7bd39cdd_5.matter = .yes ∧
      allocation check_dbce7bd39cdd_5 x = .yes ∧ x.performed check_dbce7bd39cdd_5.office check_dbce7bd39cdd_5.matter = .no :=
  missing_iff _ _
example : tests check_dbce7bd39cdd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第五条（节选）　县（区）人民政府工业和信息化主管部门负责指导、协调和实施本行政区域内碳酸钙产业发展促进工作。
直接负责事项
-/
def check_611785c54e3e_5 : Rule := ⟨.direct, "县（区）人民政府工业和信息化主管部门", "指导、协调和实施本行政区域内碳酸钙产业发展促进工作"⟩
theorem rule_611785c54e3e_5 (x : Record) :
    assess check_611785c54e3e_5 x = .missing ↔
      x.inScope check_611785c54e3e_5.office check_611785c54e3e_5.matter = .yes ∧
      allocation check_611785c54e3e_5 x = .yes ∧ x.performed check_611785c54e3e_5.office check_611785c54e3e_5.matter = .no :=
  missing_iff _ _
example : tests check_611785c54e3e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第五条（节选）　市、县（区）人民政府生态环境主管部门负责秸秆露天禁烧的监督管理工作。
直接负责事项
-/
def check_40c11a770837_5 : Rule := ⟨.direct, "市、县（区）人民政府生态环境主管部门", "秸秆露天禁烧的监督管理工作"⟩
theorem rule_40c11a770837_5 (x : Record) :
    assess check_40c11a770837_5 x = .missing ↔
      x.inScope check_40c11a770837_5.office check_40c11a770837_5.matter = .yes ∧
      allocation check_40c11a770837_5 x = .yes ∧ x.performed check_40c11a770837_5.office check_40c11a770837_5.matter = .no :=
  missing_iff _ _
example : tests check_40c11a770837_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第五条（节选）　县（区）城市管理执法部门负责本行政区域城市、镇规划区内违法建设的防控和查处工作。
直接负责事项
-/
def check_feb7e2f8412a_5 : Rule := ⟨.direct, "县（区）城市管理执法部门", "本行政区域城市、镇规划区内违法建设的防控和查处工作"⟩
theorem rule_feb7e2f8412a_5 (x : Record) :
    assess check_feb7e2f8412a_5 x = .missing ↔
      x.inScope check_feb7e2f8412a_5.office check_feb7e2f8412a_5.matter = .yes ∧
      allocation check_feb7e2f8412a_5 x = .yes ∧ x.performed check_feb7e2f8412a_5.office check_feb7e2f8412a_5.matter = .no :=
  missing_iff _ _
example : tests check_feb7e2f8412a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第五条（节选）　市、县（区）人民政府生态环境、市场监管、住房城乡建设、交通运输、城市管理、教育、民政、林业等部门按照各自职责，依法做好烟花爆竹销售、燃放管理工作。
职责分工事项
-/
def check_e6f6df3e5137_5 : Rule := ⟨.allocated, "市、县（区）人民政府生态环境、市场监管、住房城乡建设、交通运输、城市管理、教育、民政、林业等部门", "依法做好烟花爆竹销售、燃放管理工作"⟩
theorem rule_e6f6df3e5137_5 (x : Record) :
    assess check_e6f6df3e5137_5 x = .missing ↔
      x.inScope check_e6f6df3e5137_5.office check_e6f6df3e5137_5.matter = .yes ∧
      allocation check_e6f6df3e5137_5 x = .yes ∧ x.performed check_e6f6df3e5137_5.office check_e6f6df3e5137_5.matter = .no :=
  missing_iff _ _
example : tests check_e6f6df3e5137_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第四条（节选）　市和钟山县、富川瑶族自治县人民政府其他有关部门应当按照各自职责做好饮用水水源保护的相关工作。
职责分工事项
-/
def check_9547c38a30c2_4 : Rule := ⟨.allocated, "市和钟山县、富川瑶族自治县人民政府其他有关部门", "做好饮用水水源保护的相关工作"⟩
theorem rule_9547c38a30c2_4 (x : Record) :
    assess check_9547c38a30c2_4 x = .missing ↔
      x.inScope check_9547c38a30c2_4.office check_9547c38a30c2_4.matter = .yes ∧
      allocation check_9547c38a30c2_4 x = .yes ∧ x.performed check_9547c38a30c2_4.office check_9547c38a30c2_4.matter = .no :=
  missing_iff _ _
example : tests check_9547c38a30c2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第五条（节选）　龟石水库管理机构负责其管理范围内的龟石水库饮用水水源保护和管理工作。
直接负责事项
-/
def check_9547c38a30c2_5 : Rule := ⟨.direct, "龟石水库管理机构", "其管理范围内的龟石水库饮用水水源保护和管理工作"⟩
theorem rule_9547c38a30c2_5 (x : Record) :
    assess check_9547c38a30c2_5 x = .missing ↔
      x.inScope check_9547c38a30c2_5.office check_9547c38a30c2_5.matter = .yes ∧
      allocation check_9547c38a30c2_5 x = .yes ∧ x.performed check_9547c38a30c2_5.office check_9547c38a30c2_5.matter = .no :=
  missing_iff _ _
example : tests check_9547c38a30c2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十四条（节选）　龟石水库管理机构负责其管理范围内的水面垃圾及时打捞和转运工作。
直接负责事项
-/
def check_9547c38a30c2_14 : Rule := ⟨.direct, "龟石水库管理机构", "其管理范围内的水面垃圾及时打捞和转运工作"⟩
theorem rule_9547c38a30c2_14 (x : Record) :
    assess check_9547c38a30c2_14 x = .missing ↔
      x.inScope check_9547c38a30c2_14.office check_9547c38a30c2_14.matter = .yes ∧
      allocation check_9547c38a30c2_14 x = .yes ∧ x.performed check_9547c38a30c2_14.office check_9547c38a30c2_14.matter = .no :=
  missing_iff _ _
example : tests check_9547c38a30c2_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
