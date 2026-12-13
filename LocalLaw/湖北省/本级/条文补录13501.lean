import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第二十七条（节选）　国家出资企业的改制、关联交易、资产评估、资产转让等重大事项依照《中华人民共和国企业国有资产法》进行。
转引依据与办理记录
-/
def check_1607f82761db_27 : Rule :=
  ⟨"国家出资企业的改制、关联交易、资产评估、资产转让等重大事项", "《中华人民共和国企业国有资产法》", "进行", .direct⟩
theorem rule_1607f82761db_27 (e : Evidence) :
    documented check_1607f82761db_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_1607f82761db_27.matter = .yes ∧
      e.identified check_1607f82761db_27.basis = .yes ∧ e.fits check_1607f82761db_27.matter check_1607f82761db_27.basis = .yes ∧
      condition check_1607f82761db_27.mode e = true ∧ e.performed check_1607f82761db_27.basis check_1607f82761db_27.action = .yes :=
  documented_iff check_1607f82761db_27 e
example : tests check_1607f82761db_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第七条（节选）　司法鉴定行业协会依照协会章程开展活动，加强会员职业道德建设和行业自律管理，依法保护会员的合法权益，提高行业业务能力、鉴定质量和服务水平。
转引依据与办理记录
-/
def check_8d9affa2c75a_7 : Rule :=
  ⟨"司法鉴定行业协会", "协会章程", "开展活动，加强会员职业道德建设和行业自律管理，依法保护会员的合法权益，提高行业业务能力、鉴定质量和服务水平", .direct⟩
theorem rule_8d9affa2c75a_7 (e : Evidence) :
    documented check_8d9affa2c75a_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_8d9affa2c75a_7.matter = .yes ∧
      e.identified check_8d9affa2c75a_7.basis = .yes ∧ e.fits check_8d9affa2c75a_7.matter check_8d9affa2c75a_7.basis = .yes ∧
      condition check_8d9affa2c75a_7.mode e = true ∧ e.performed check_8d9affa2c75a_7.basis check_8d9affa2c75a_7.action = .yes :=
  documented_iff check_8d9affa2c75a_7 e
example : tests check_8d9affa2c75a_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十六条（节选）　（四）征收城市郊区的菜地，应当按照国家和省有关规定缴纳新菜地开发建设基金。
转引依据与办理记录
-/
def check_4631bcea6ac5_26 : Rule :=
  ⟨"（四）征收城市郊区的菜地，应当", "国家和省有关规定", "缴纳新菜地开发建设基金", .direct⟩
theorem rule_4631bcea6ac5_26 (e : Evidence) :
    documented check_4631bcea6ac5_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_4631bcea6ac5_26.matter = .yes ∧
      e.identified check_4631bcea6ac5_26.basis = .yes ∧ e.fits check_4631bcea6ac5_26.matter check_4631bcea6ac5_26.basis = .yes ∧
      condition check_4631bcea6ac5_26.mode e = true ∧ e.performed check_4631bcea6ac5_26.basis check_4631bcea6ac5_26.action = .yes :=
  documented_iff check_4631bcea6ac5_26 e
example : tests check_4631bcea6ac5_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十九条（节选）　（二）市、县人民政府土地行政主管部门对建设项目用方案，按照《实施条例》和本实施办法第二十四条、第二十五条、第二十七条的规定上报有批准权的人民政府批准。
转引依据与办理记录
-/
def check_4631bcea6ac5_29 : Rule :=
  ⟨"（二）市、县人民政府土地行政主管部门对建设项目用方案，", "《实施条例》和本实施办法第二十四条、第二十五条、第二十七条的规定", "上报有批准权的人民政府批准", .direct⟩
theorem rule_4631bcea6ac5_29 (e : Evidence) :
    documented check_4631bcea6ac5_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_4631bcea6ac5_29.matter = .yes ∧
      e.identified check_4631bcea6ac5_29.basis = .yes ∧ e.fits check_4631bcea6ac5_29.matter check_4631bcea6ac5_29.basis = .yes ∧
      condition check_4631bcea6ac5_29.mode e = true ∧ e.performed check_4631bcea6ac5_29.basis check_4631bcea6ac5_29.action = .yes :=
  documented_iff check_4631bcea6ac5_29 e
example : tests check_4631bcea6ac5_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第五十二条（节选）　经批准设立的其他教育机构的安全工作，参照本条例执行。
参照依据与可比性记录
-/
def check_baff3bd55a11_52 : Rule :=
  ⟨"经批准设立的其他教育机构的安全工作，", "本条例", "执行", .reference⟩
theorem rule_baff3bd55a11_52 (e : Evidence) :
    documented check_baff3bd55a11_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_baff3bd55a11_52.matter = .yes ∧
      e.identified check_baff3bd55a11_52.basis = .yes ∧ e.fits check_baff3bd55a11_52.matter check_baff3bd55a11_52.basis = .yes ∧
      condition check_baff3bd55a11_52.mode e = true ∧ e.performed check_baff3bd55a11_52.basis check_baff3bd55a11_52.action = .yes :=
  documented_iff check_baff3bd55a11_52 e
example : tests check_baff3bd55a11_52 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第四条（节选）　专项监督检查是根据国家需要和社会要求，对特定产品进行的全省范围的检查。
转引依据与办理记录
-/
def check_eb8144c73feb_4 : Rule :=
  ⟨"专项监督检查是", "国家需要和社会要求", "对特定产品进行的全省范围的检查", .direct⟩
theorem rule_eb8144c73feb_4 (e : Evidence) :
    documented check_eb8144c73feb_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb8144c73feb_4.matter = .yes ∧
      e.identified check_eb8144c73feb_4.basis = .yes ∧ e.fits check_eb8144c73feb_4.matter check_eb8144c73feb_4.basis = .yes ∧
      condition check_eb8144c73feb_4.mode e = true ∧ e.performed check_eb8144c73feb_4.basis check_eb8144c73feb_4.action = .yes :=
  documented_iff check_eb8144c73feb_4 e
example : tests check_eb8144c73feb_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第九条（节选）　台湾同胞在本省享受西部地区优惠政策的地方投资的，其待遇按照国家对西部地区优惠政策执行。
转引依据与办理记录
-/
def check_fad502b8d07c_9 : Rule :=
  ⟨"台湾同胞在本省享受西部地区优惠政策的地方投资的，其待遇", "国家对西部地区优惠政策", "执行", .direct⟩
theorem rule_fad502b8d07c_9 (e : Evidence) :
    documented check_fad502b8d07c_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_fad502b8d07c_9.matter = .yes ∧
      e.identified check_fad502b8d07c_9.basis = .yes ∧ e.fits check_fad502b8d07c_9.matter check_fad502b8d07c_9.basis = .yes ∧
      condition check_fad502b8d07c_9.mode e = true ∧ e.performed check_fad502b8d07c_9.basis check_fad502b8d07c_9.action = .yes :=
  documented_iff check_fad502b8d07c_9 e
example : tests check_fad502b8d07c_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十九条（节选）　违反本办法的行为，按照国家有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_f689939c800a_29 : Rule :=
  ⟨"违反本办法的行为，", "国家有关法律、法规的规定", "处理", .direct⟩
theorem rule_f689939c800a_29 (e : Evidence) :
    documented check_f689939c800a_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_f689939c800a_29.matter = .yes ∧
      e.identified check_f689939c800a_29.basis = .yes ∧ e.fits check_f689939c800a_29.matter check_f689939c800a_29.basis = .yes ∧
      condition check_f689939c800a_29.mode e = true ∧ e.performed check_f689939c800a_29.basis check_f689939c800a_29.action = .yes :=
  documented_iff check_f689939c800a_29 e
example : tests check_f689939c800a_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第十三条（节选）　流出方应当依照合同约定向流入方转移林权，协助流入方依法申请林权登记，监督流入方依法保护和合理利用森林资源，发现违法行为立即报告林业主管部门。
转引依据与办理记录
-/
def check_e2a8a2e390c8_13 : Rule :=
  ⟨"流出方应当", "合同约定", "向流入方转移林权，协助流入方依法申请林权登记，监督流入方依法保护和合理利用森林资源，发现违法行为立即报告林业主管部门", .direct⟩
theorem rule_e2a8a2e390c8_13 (e : Evidence) :
    documented check_e2a8a2e390c8_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_e2a8a2e390c8_13.matter = .yes ∧
      e.identified check_e2a8a2e390c8_13.basis = .yes ∧ e.fits check_e2a8a2e390c8_13.matter check_e2a8a2e390c8_13.basis = .yes ∧
      condition check_e2a8a2e390c8_13.mode e = true ∧ e.performed check_e2a8a2e390c8_13.basis check_e2a8a2e390c8_13.action = .yes :=
  documented_iff check_e2a8a2e390c8_13 e
example : tests check_e2a8a2e390c8_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第十四条（节选）　流入方有权按照流转合同约定，依法自主开展林业生产经营活动。
转引依据与办理记录
-/
def check_e2a8a2e390c8_14 : Rule :=
  ⟨"流入方有权", "流转合同约定", "依法自主开展林业生产经营活动", .direct⟩
theorem rule_e2a8a2e390c8_14 (e : Evidence) :
    documented check_e2a8a2e390c8_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_e2a8a2e390c8_14.matter = .yes ∧
      e.identified check_e2a8a2e390c8_14.basis = .yes ∧ e.fits check_e2a8a2e390c8_14.matter check_e2a8a2e390c8_14.basis = .yes ∧
      condition check_e2a8a2e390c8_14.mode e = true ∧ e.performed check_e2a8a2e390c8_14.basis check_e2a8a2e390c8_14.action = .yes :=
  documented_iff check_e2a8a2e390c8_14 e
example : tests check_e2a8a2e390c8_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第三条（节选）　县级以上红十字会是中国红十字会的地方组织，是中国共产党领导下的群团组织，是从事人道主义工作的社会救助团体，依法取得社会团体法人资格，依照法律、法规和中国红十字会章程开展工作。
转引依据与办理记录
-/
def check_0bf31ff8f023_3 : Rule :=
  ⟨"县级以上红十字会是中国红十字会的地方组织，是中国共产党领导下的群团组织，是从事人道主义工作的社会救助团体，依法取得社会团体法人资格，", "法律、法规和中国红十字会章程", "开展工作", .direct⟩
theorem rule_0bf31ff8f023_3 (e : Evidence) :
    documented check_0bf31ff8f023_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_0bf31ff8f023_3.matter = .yes ∧
      e.identified check_0bf31ff8f023_3.basis = .yes ∧ e.fits check_0bf31ff8f023_3.matter check_0bf31ff8f023_3.basis = .yes ∧
      condition check_0bf31ff8f023_3.mode e = true ∧ e.performed check_0bf31ff8f023_3.basis check_0bf31ff8f023_3.action = .yes :=
  documented_iff check_0bf31ff8f023_3 e
example : tests check_0bf31ff8f023_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
