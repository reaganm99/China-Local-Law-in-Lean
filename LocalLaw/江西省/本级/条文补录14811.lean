import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第三十七条（节选）　符合国家规定的公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆等公共文化设施，其管理单位可以采取委托、授权、合作等方式开展文化创意产品开发，取得的收入按照国家有关规定纳入本单位预算统一管理，用于加强公共文化服务、继续投入文化创意产品开发或者对符合规定的人员予以激励。
转引依据与办理记录
-/
def check_4043d8a9983f_37 : Rule :=
  ⟨"符合国家规定的公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆等公共文化设施，其管理单位可以采取委托、授权、合作等方式开展文化创意产品开发，取得的收入", "国家有关规定", "纳入本单位预算统一管理，用于加强公共文化服务、继续投入文化创意产品开发或者对符合规定的人员予以激励", .direct⟩
theorem rule_4043d8a9983f_37 (e : Evidence) :
    documented check_4043d8a9983f_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_4043d8a9983f_37.matter = .yes ∧
      e.identified check_4043d8a9983f_37.basis = .yes ∧ e.fits check_4043d8a9983f_37.matter check_4043d8a9983f_37.basis = .yes ∧
      condition check_4043d8a9983f_37.mode e = true ∧ e.performed check_4043d8a9983f_37.basis check_4043d8a9983f_37.action = .yes :=
  documented_iff check_4043d8a9983f_37 e
example : tests check_4043d8a9983f_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第十六条（节选）　具体审定办法按照国家和省有关规定执行。
转引依据与办理记录
-/
def check_71ae564d8fc3_16 : Rule :=
  ⟨"具体审定办法", "国家和省有关规定", "执行", .direct⟩
theorem rule_71ae564d8fc3_16 (e : Evidence) :
    documented check_71ae564d8fc3_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_71ae564d8fc3_16.matter = .yes ∧
      e.identified check_71ae564d8fc3_16.basis = .yes ∧ e.fits check_71ae564d8fc3_16.matter check_71ae564d8fc3_16.basis = .yes ∧
      condition check_71ae564d8fc3_16.mode e = true ∧ e.performed check_71ae564d8fc3_16.basis check_71ae564d8fc3_16.action = .yes :=
  documented_iff check_71ae564d8fc3_16 e
example : tests check_71ae564d8fc3_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d71f4a72c09ad
原文节选
第二十条（节选）　列入国家非主要农作物登记目录的品种，在推广前应当按照国家有关规定登记。
转引依据与办理记录
-/
def check_71ae564d8fc3_20 : Rule :=
  ⟨"列入国家非主要农作物登记目录的品种，在推广前应当", "国家有关规定", "登记", .direct⟩
theorem rule_71ae564d8fc3_20 (e : Evidence) :
    documented check_71ae564d8fc3_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_71ae564d8fc3_20.matter = .yes ∧
      e.identified check_71ae564d8fc3_20.basis = .yes ∧ e.fits check_71ae564d8fc3_20.matter check_71ae564d8fc3_20.basis = .yes ∧
      condition check_71ae564d8fc3_20.mode e = true ∧ e.performed check_71ae564d8fc3_20.basis check_71ae564d8fc3_20.action = .yes :=
  documented_iff check_71ae564d8fc3_20 e
example : tests check_71ae564d8fc3_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第三十八条（节选）　鉴定人出庭发生的交通费、住宿费、伙食补助费和误工费标准，按照有关规定执行。
转引依据与办理记录
-/
def check_f31bf9506cb9_38 : Rule :=
  ⟨"鉴定人出庭发生的交通费、住宿费、伙食补助费和误工费标准，", "有关规定", "执行", .direct⟩
theorem rule_f31bf9506cb9_38 (e : Evidence) :
    documented check_f31bf9506cb9_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_f31bf9506cb9_38.matter = .yes ∧
      e.identified check_f31bf9506cb9_38.basis = .yes ∧ e.fits check_f31bf9506cb9_38.matter check_f31bf9506cb9_38.basis = .yes ∧
      condition check_f31bf9506cb9_38.mode e = true ∧ e.performed check_f31bf9506cb9_38.basis check_f31bf9506cb9_38.action = .yes :=
  documented_iff check_f31bf9506cb9_38 e
example : tests check_f31bf9506cb9_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第二十八条（节选）　属于国家所有的档案复制件的交换、转让，按照国家有关规定办理。
转引依据与办理记录
-/
def check_df63097d177b_28 : Rule :=
  ⟨"属于国家所有的档案复制件的交换、转让，", "国家有关规定", "办理", .direct⟩
theorem rule_df63097d177b_28 (e : Evidence) :
    documented check_df63097d177b_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_df63097d177b_28.matter = .yes ∧
      e.identified check_df63097d177b_28.basis = .yes ∧ e.fits check_df63097d177b_28.matter check_df63097d177b_28.basis = .yes ∧
      condition check_df63097d177b_28.mode e = true ∧ e.performed check_df63097d177b_28.basis check_df63097d177b_28.action = .yes :=
  documented_iff check_df63097d177b_28 e
example : tests check_df63097d177b_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
