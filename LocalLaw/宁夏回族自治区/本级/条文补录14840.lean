import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁夏回族自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9591328b5
原文节选
第二十三条（节选）　国家机关中从事专业技术工作的人员的继续教育，参照本条例执行。
参照依据与可比性记录
-/
def check_580fd4d878e2_23 : Rule :=
  ⟨"国家机关中从事专业技术工作的人员的继续教育，", "本条例", "执行", .reference⟩
theorem rule_580fd4d878e2_23 (e : Evidence) :
    documented check_580fd4d878e2_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_580fd4d878e2_23.matter = .yes ∧
      e.identified check_580fd4d878e2_23.basis = .yes ∧ e.fits check_580fd4d878e2_23.matter check_580fd4d878e2_23.basis = .yes ∧
      condition check_580fd4d878e2_23.mode e = true ∧ e.performed check_580fd4d878e2_23.basis check_580fd4d878e2_23.action = .yes :=
  documented_iff check_580fd4d878e2_23 e
example : tests check_580fd4d878e2_23 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会公示地方性法规草案规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c539a2ee77e0
原文节选
第十一条（节选）　设区的市人民代表大会常务委员会公示地方性法规草案，参照本规定执行。
参照依据与可比性记录
-/
def check_400a51e4ba9e_11 : Rule :=
  ⟨"设区的市人民代表大会常务委员会公示地方性法规草案，", "本规定", "执行", .reference⟩
theorem rule_400a51e4ba9e_11 (e : Evidence) :
    documented check_400a51e4ba9e_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_400a51e4ba9e_11.matter = .yes ∧
      e.identified check_400a51e4ba9e_11.basis = .yes ∧ e.fits check_400a51e4ba9e_11.matter check_400a51e4ba9e_11.basis = .yes ∧
      condition check_400a51e4ba9e_11.mode e = true ∧ e.performed check_400a51e4ba9e_11.basis check_400a51e4ba9e_11.action = .yes :=
  documented_iff check_400a51e4ba9e_11 e
example : tests check_400a51e4ba9e_11 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第十二条（节选）　有关公民、法人和其他组织的代表可以按照公告规定向听证机构提交报名申请。
转引依据与办理记录
-/
def check_56df9d197ce4_12 : Rule :=
  ⟨"有关公民、法人和其他组织的代表可以", "公告规定", "向听证机构提交报名申请", .direct⟩
theorem rule_56df9d197ce4_12 (e : Evidence) :
    documented check_56df9d197ce4_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_56df9d197ce4_12.matter = .yes ∧
      e.identified check_56df9d197ce4_12.basis = .yes ∧ e.fits check_56df9d197ce4_12.matter check_56df9d197ce4_12.basis = .yes ∧
      condition check_56df9d197ce4_12.mode e = true ∧ e.performed check_56df9d197ce4_12.basis check_56df9d197ce4_12.action = .yes :=
  documented_iff check_56df9d197ce4_12 e
example : tests check_56df9d197ce4_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c53d4c3c7834
原文节选
第二十六条（节选）　设区的市人民代表大会常务委员会举行立法听证会，参照本条例执行。
参照依据与可比性记录
-/
def check_56df9d197ce4_26 : Rule :=
  ⟨"设区的市人民代表大会常务委员会举行立法听证会，", "本条例", "执行", .reference⟩
theorem rule_56df9d197ce4_26 (e : Evidence) :
    documented check_56df9d197ce4_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_56df9d197ce4_26.matter = .yes ∧
      e.identified check_56df9d197ce4_26.basis = .yes ∧ e.fits check_56df9d197ce4_26.matter check_56df9d197ce4_26.basis = .yes ∧
      condition check_56df9d197ce4_26.mode e = true ∧ e.performed check_56df9d197ce4_26.basis check_56df9d197ce4_26.action = .yes :=
  documented_iff check_56df9d197ce4_26 e
example : tests check_56df9d197ce4_26 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第十三条（节选）　经营者不履行约定义务的，应当按照消费者的要求予以换房或者退房。
转引依据与办理记录
-/
def check_3bcca7453f14_13 : Rule :=
  ⟨"经营者不履行约定义务的，应当", "消费者的要求", "予以换房或者退房", .direct⟩
theorem rule_3bcca7453f14_13 (e : Evidence) :
    documented check_3bcca7453f14_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_3bcca7453f14_13.matter = .yes ∧
      e.identified check_3bcca7453f14_13.basis = .yes ∧ e.fits check_3bcca7453f14_13.matter check_3bcca7453f14_13.basis = .yes ∧
      condition check_3bcca7453f14_13.mode e = true ∧ e.performed check_3bcca7453f14_13.basis check_3bcca7453f14_13.action = .yes :=
  documented_iff check_3bcca7453f14_13 e
example : tests check_3bcca7453f14_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十二条（节选）　从事农业机械生产作业服务的收入，按照国家有关规定给予税收优惠。
转引依据与办理记录
-/
def check_7e82613b92be_32 : Rule :=
  ⟨"从事农业机械生产作业服务的收入，", "国家有关规定", "给予税收优惠", .direct⟩
theorem rule_7e82613b92be_32 (e : Evidence) :
    documented check_7e82613b92be_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_7e82613b92be_32.matter = .yes ∧
      e.identified check_7e82613b92be_32.basis = .yes ∧ e.fits check_7e82613b92be_32.matter check_7e82613b92be_32.basis = .yes ∧
      condition check_7e82613b92be_32.mode e = true ∧ e.performed check_7e82613b92be_32.basis check_7e82613b92be_32.action = .yes :=
  documented_iff check_7e82613b92be_32 e
example : tests check_7e82613b92be_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01639107d449534b
原文节选
第十四条（节选）　自治区行政区域内的教育、科技、文化、卫生、体育等事业单位以及其他企业化管理的事业单位实行厂务公开，参照本条例执行。
参照依据与可比性记录
-/
def check_09f06efc14a4_14 : Rule :=
  ⟨"自治区行政区域内的教育、科技、文化、卫生、体育等事业单位以及其他企业化管理的事业单位实行厂务公开，", "本条例", "执行", .reference⟩
theorem rule_09f06efc14a4_14 (e : Evidence) :
    documented check_09f06efc14a4_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_09f06efc14a4_14.matter = .yes ∧
      e.identified check_09f06efc14a4_14.basis = .yes ∧ e.fits check_09f06efc14a4_14.matter check_09f06efc14a4_14.basis = .yes ∧
      condition check_09f06efc14a4_14.mode e = true ∧ e.performed check_09f06efc14a4_14.basis check_09f06efc14a4_14.action = .yes :=
  documented_iff check_09f06efc14a4_14 e
example : tests check_09f06efc14a4_14 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第五十二条（节选）　从事拆解废旧机动车、废弃电器电子产品等物资的单位，应当依法取得相应资质，按照国家技术规范进行拆解。
转引依据与办理记录
-/
def check_81eb94a0b204_52 : Rule :=
  ⟨"从事拆解废旧机动车、废弃电器电子产品等物资的单位，应当依法取得相应资质，", "国家技术规范", "进行拆解", .direct⟩
theorem rule_81eb94a0b204_52 (e : Evidence) :
    documented check_81eb94a0b204_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_81eb94a0b204_52.matter = .yes ∧
      e.identified check_81eb94a0b204_52.basis = .yes ∧ e.fits check_81eb94a0b204_52.matter check_81eb94a0b204_52.basis = .yes ∧
      condition check_81eb94a0b204_52.mode e = true ∧ e.performed check_81eb94a0b204_52.basis check_81eb94a0b204_52.action = .yes :=
  documented_iff check_81eb94a0b204_52 e
example : tests check_81eb94a0b204_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第六条（节选）　县级以上人民政府土地行政主管部门和农业行政主管部门，按照本条例的规定，负责本行政区域内基本农田保护的管理和监督工作。
转引依据与办理记录
-/
def check_8cc958491582_6 : Rule :=
  ⟨"县级以上人民政府土地行政主管部门和农业行政主管部门，", "本条例的规定", "负责本行政区域内基本农田保护的管理和监督工作", .direct⟩
theorem rule_8cc958491582_6 (e : Evidence) :
    documented check_8cc958491582_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_8cc958491582_6.matter = .yes ∧
      e.identified check_8cc958491582_6.basis = .yes ∧ e.fits check_8cc958491582_6.matter check_8cc958491582_6.basis = .yes ∧
      condition check_8cc958491582_6.mode e = true ∧ e.performed check_8cc958491582_6.basis check_8cc958491582_6.action = .yes :=
  documented_iff check_8cc958491582_6 e
example : tests check_8cc958491582_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第五条（节选）　各级归国华侨联合会是团结、联系广大归侨、侨眷的人民团体，按照其章程开展社会活动，依法维护归侨、侨眷的合法权益。
转引依据与办理记录
-/
def check_a65552261a7d_5 : Rule :=
  ⟨"各级归国华侨联合会是团结、联系广大归侨、侨眷的人民团体，", "其章程", "开展社会活动，依法维护归侨、侨眷的合法权益", .direct⟩
theorem rule_a65552261a7d_5 (e : Evidence) :
    documented check_a65552261a7d_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_a65552261a7d_5.matter = .yes ∧
      e.identified check_a65552261a7d_5.basis = .yes ∧ e.fits check_a65552261a7d_5.matter check_a65552261a7d_5.basis = .yes ∧
      condition check_a65552261a7d_5.mode e = true ∧ e.performed check_a65552261a7d_5.basis check_a65552261a7d_5.action = .yes :=
  documented_iff check_a65552261a7d_5 e
example : tests check_a65552261a7d_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01639107a31c5364
原文节选
第三十一条（节选）　在自治区定居的香港特别行政区和澳门特别行政区居民及其眷属，外籍华人居住在本自治区具有我国国籍眷属的权益保护，参照本办法执行。
参照依据与可比性记录
-/
def check_a65552261a7d_31 : Rule :=
  ⟨"在自治区定居的香港特别行政区和澳门特别行政区居民及其眷属，外籍华人居住在本自治区具有我国国籍眷属的权益保护，", "本办法", "执行", .reference⟩
theorem rule_a65552261a7d_31 (e : Evidence) :
    documented check_a65552261a7d_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_a65552261a7d_31.matter = .yes ∧
      e.identified check_a65552261a7d_31.basis = .yes ∧ e.fits check_a65552261a7d_31.matter check_a65552261a7d_31.basis = .yes ∧
      condition check_a65552261a7d_31.mode e = true ∧ e.performed check_a65552261a7d_31.basis check_a65552261a7d_31.action = .yes :=
  documented_iff check_a65552261a7d_31 e
example : tests check_a65552261a7d_31 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第三十条（节选）　文物商店购买、销售的文物和拍卖企业拍卖的文物，应当按照国家有关规定作出记录，并于销售、拍卖文物之日起三十日内，向自治区文物行政主管部门备案。
转引依据与办理记录
-/
def check_c16c85cf3155_30 : Rule :=
  ⟨"文物商店购买、销售的文物和拍卖企业拍卖的文物，应当", "国家有关规定", "作出记录，并于销售、拍卖文物之日起三十日内，向自治区文物行政主管部门备案", .direct⟩
theorem rule_c16c85cf3155_30 (e : Evidence) :
    documented check_c16c85cf3155_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_c16c85cf3155_30.matter = .yes ∧
      e.identified check_c16c85cf3155_30.basis = .yes ∧ e.fits check_c16c85cf3155_30.matter check_c16c85cf3155_30.basis = .yes ∧
      condition check_c16c85cf3155_30.mode e = true ∧ e.performed check_c16c85cf3155_30.basis check_c16c85cf3155_30.action = .yes :=
  documented_iff check_c16c85cf3155_30 e
example : tests check_c16c85cf3155_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十四条（节选）　地方标准和企业标准实施后，标准制定部门应当根据科学技术发展、市场需要和相应国家标准、行业标准发布情况对其进行复审，以确定现行标准继续有效或予以修订、废止。
转引依据与办理记录
-/
def check_f50ca03f939c_14 : Rule :=
  ⟨"地方标准和企业标准实施后，标准制定部门应当", "科学技术发展、市场需要和相应国家标准、行业标准", "发布情况对其进行复审，以确定现行标准继续有效或予以修订、废止", .direct⟩
theorem rule_f50ca03f939c_14 (e : Evidence) :
    documented check_f50ca03f939c_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_f50ca03f939c_14.matter = .yes ∧
      e.identified check_f50ca03f939c_14.basis = .yes ∧ e.fits check_f50ca03f939c_14.matter check_f50ca03f939c_14.basis = .yes ∧
      condition check_f50ca03f939c_14.mode e = true ∧ e.performed check_f50ca03f939c_14.basis check_f50ca03f939c_14.action = .yes :=
  documented_iff check_f50ca03f939c_14 e
example : tests check_f50ca03f939c_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第四十八条（节选）　未设镇建制的居民区、独立工矿区、工业园区、开发区、风景名胜区等区域，参照本条例执行。
参照依据与可比性记录
-/
def check_788d88d6087e_48 : Rule :=
  ⟨"未设镇建制的居民区、独立工矿区、工业园区、开发区、风景名胜区等区域，", "本条例", "执行", .reference⟩
theorem rule_788d88d6087e_48 (e : Evidence) :
    documented check_788d88d6087e_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_788d88d6087e_48.matter = .yes ∧
      e.identified check_788d88d6087e_48.basis = .yes ∧ e.fits check_788d88d6087e_48.matter check_788d88d6087e_48.basis = .yes ∧
      condition check_788d88d6087e_48.mode e = true ∧ e.performed check_788d88d6087e_48.basis check_788d88d6087e_48.action = .yes :=
  documented_iff check_788d88d6087e_48 e
example : tests check_788d88d6087e_48 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十条（节选）　港、澳、台地区以及国外的建设工程勘察、设计单位到自治区行政区域内从事建设工程勘察、设计活动的，按照国家有关规定办理。
转引依据与办理记录
-/
def check_6ee58cbdb214_10 : Rule :=
  ⟨"港、澳、台地区以及国外的建设工程勘察、设计单位到自治区行政区域内从事建设工程勘察、设计活动的，", "国家有关规定", "办理", .direct⟩
theorem rule_6ee58cbdb214_10 (e : Evidence) :
    documented check_6ee58cbdb214_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_6ee58cbdb214_10.matter = .yes ∧
      e.identified check_6ee58cbdb214_10.basis = .yes ∧ e.fits check_6ee58cbdb214_10.matter check_6ee58cbdb214_10.basis = .yes ∧
      condition check_6ee58cbdb214_10.mode e = true ∧ e.performed check_6ee58cbdb214_10.basis check_6ee58cbdb214_10.action = .yes :=
  documented_iff check_6ee58cbdb214_10 e
example : tests check_6ee58cbdb214_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d84d2ac26a3
原文节选
第十四条（节选）　建设工程勘察、设计依照国家和自治区的有关规定实行招标发包或者直接发包。
转引依据与办理记录
-/
def check_6ee58cbdb214_14 : Rule :=
  ⟨"建设工程勘察、设计", "国家和自治区的有关规定", "实行招标发包或者直接发包", .direct⟩
theorem rule_6ee58cbdb214_14 (e : Evidence) :
    documented check_6ee58cbdb214_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_6ee58cbdb214_14.matter = .yes ∧
      e.identified check_6ee58cbdb214_14.basis = .yes ∧ e.fits check_6ee58cbdb214_14.matter check_6ee58cbdb214_14.basis = .yes ∧
      condition check_6ee58cbdb214_14.mode e = true ∧ e.performed check_6ee58cbdb214_14.basis check_6ee58cbdb214_14.action = .yes :=
  documented_iff check_6ee58cbdb214_14 e
example : tests check_6ee58cbdb214_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十九条（节选）　车辆通行费收费标准的制定和调整，应当按照规定的程序审批和报备案。
转引依据与办理记录
-/
def check_7c328f5835db_19 : Rule :=
  ⟨"车辆通行费收费标准的制定和调整，应当", "规定的程序", "审批和报备案", .direct⟩
theorem rule_7c328f5835db_19 (e : Evidence) :
    documented check_7c328f5835db_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_7c328f5835db_19.matter = .yes ∧
      e.identified check_7c328f5835db_19.basis = .yes ∧ e.fits check_7c328f5835db_19.matter check_7c328f5835db_19.basis = .yes ∧
      condition check_7c328f5835db_19.mode e = true ∧ e.performed check_7c328f5835db_19.basis check_7c328f5835db_19.action = .yes :=
  documented_iff check_7c328f5835db_19 e
example : tests check_7c328f5835db_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第三十条（节选）　自治区人民政府交通主管部门或者其委托的管理公路机构，应当按照有关法律、法规的规定，依法对收费公路的经营者和收费站进行监督检查。
转引依据与办理记录
-/
def check_7c328f5835db_30 : Rule :=
  ⟨"自治区人民政府交通主管部门或者其委托的管理公路机构，应当", "有关法律、法规的规定", "依法对收费公路的经营者和收费站进行监督检查", .direct⟩
theorem rule_7c328f5835db_30 (e : Evidence) :
    documented check_7c328f5835db_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_7c328f5835db_30.matter = .yes ∧
      e.identified check_7c328f5835db_30.basis = .yes ∧ e.fits check_7c328f5835db_30.matter check_7c328f5835db_30.basis = .yes ∧
      condition check_7c328f5835db_30.mode e = true ∧ e.performed check_7c328f5835db_30.basis check_7c328f5835db_30.action = .yes :=
  documented_iff check_7c328f5835db_30 e
example : tests check_7c328f5835db_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第四条（节选）　科协在法律、法规规定的范围内，依照科协章程，管理内部事务，积极主动、独立负责地开展工作。
转引依据与办理记录
-/
def check_ae48ca3e0447_4 : Rule :=
  ⟨"科协在法律、法规规定的范围内，", "科协章程", "管理内部事务，积极主动、独立负责地开展工作", .direct⟩
theorem rule_ae48ca3e0447_4 (e : Evidence) :
    documented check_ae48ca3e0447_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_ae48ca3e0447_4.matter = .yes ∧
      e.identified check_ae48ca3e0447_4.basis = .yes ∧ e.fits check_ae48ca3e0447_4.matter check_ae48ca3e0447_4.basis = .yes ∧
      condition check_ae48ca3e0447_4.mode e = true ∧ e.performed check_ae48ca3e0447_4.basis check_ae48ca3e0447_4.action = .yes :=
  documented_iff check_ae48ca3e0447_4 e
example : tests check_ae48ca3e0447_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十二条（节选）　县级以上科协办事机构按机构编制的有关规定设置，其工作人员，科协所属的事业单位及其工作人员，按照国家和自治区的有关规定进行管理。
转引依据与办理记录
-/
def check_ae48ca3e0447_12 : Rule :=
  ⟨"县级以上科协办事机构按机构编制的有关规定设置，其工作人员，科协所属的事业单位及其工作人员，", "国家和自治区的有关规定", "进行管理", .direct⟩
theorem rule_ae48ca3e0447_12 (e : Evidence) :
    documented check_ae48ca3e0447_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_ae48ca3e0447_12.matter = .yes ∧
      e.identified check_ae48ca3e0447_12.basis = .yes ∧ e.fits check_ae48ca3e0447_12.matter check_ae48ca3e0447_12.basis = .yes ∧
      condition check_ae48ca3e0447_12.mode e = true ∧ e.performed check_ae48ca3e0447_12.basis check_ae48ca3e0447_12.action = .yes :=
  documented_iff check_ae48ca3e0447_12 e
example : tests check_ae48ca3e0447_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十七条（节选）　科协所属学会创办的科学技术服务机构依法从事科学技术开发、技术转让、技术咨询、技术服务所取得的收入，依照有关规定享受税、费优惠待遇。
转引依据与办理记录
-/
def check_ae48ca3e0447_27 : Rule :=
  ⟨"科协所属学会创办的科学技术服务机构依法从事科学技术开发、技术转让、技术咨询、技术服务所取得的收入，", "有关规定", "享受税、费优惠待遇", .direct⟩
theorem rule_ae48ca3e0447_27 (e : Evidence) :
    documented check_ae48ca3e0447_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_ae48ca3e0447_27.matter = .yes ∧
      e.identified check_ae48ca3e0447_27.basis = .yes ∧ e.fits check_ae48ca3e0447_27.matter check_ae48ca3e0447_27.basis = .yes ∧
      condition check_ae48ca3e0447_27.mode e = true ∧ e.performed check_ae48ca3e0447_27.basis check_ae48ca3e0447_27.action = .yes :=
  documented_iff check_ae48ca3e0447_27 e
example : tests check_ae48ca3e0447_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e779444cc
原文节选
第二条（节选）　凡在本自治区行政区域内的国家机关、社会团体、企业事业组织、个体工商户和自治区在区外、港澳地区、国外举办的企业事业组织等统计调查对象，必须依照本条例向统计部门如实提供统计资料，并接受统计部门和统计检查人员的监督、检查。
转引依据与办理记录
-/
def check_08ed4e88bc27_2 : Rule :=
  ⟨"凡在本自治区行政区域内的国家机关、社会团体、企业事业组织、个体工商户和自治区在区外、港澳地区、国外举办的企业事业组织等统计调查对象，必须", "本条例", "向统计部门如实提供统计资料，并接受统计部门和统计检查人员的监督、检查", .direct⟩
theorem rule_08ed4e88bc27_2 (e : Evidence) :
    documented check_08ed4e88bc27_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_08ed4e88bc27_2.matter = .yes ∧
      e.identified check_08ed4e88bc27_2.basis = .yes ∧ e.fits check_08ed4e88bc27_2.matter check_08ed4e88bc27_2.basis = .yes ∧
      condition check_08ed4e88bc27_2.mode e = true ∧ e.performed check_08ed4e88bc27_2.basis check_08ed4e88bc27_2.action = .yes :=
  documented_iff check_08ed4e88bc27_2 e
example : tests check_08ed4e88bc27_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十七条（节选）　受委托的组织以委托机关的名义开展行政执法活动，应当参照本条例的有关规定执行。
参照依据与可比性记录
-/
def check_59a581020a34_17 : Rule :=
  ⟨"受委托的组织以委托机关的名义开展行政执法活动，应当", "本条例的有关规定", "执行", .reference⟩
theorem rule_59a581020a34_17 (e : Evidence) :
    documented check_59a581020a34_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_59a581020a34_17.matter = .yes ∧
      e.identified check_59a581020a34_17.basis = .yes ∧ e.fits check_59a581020a34_17.matter check_59a581020a34_17.basis = .yes ∧
      condition check_59a581020a34_17.mode e = true ∧ e.performed check_59a581020a34_17.basis check_59a581020a34_17.action = .yes :=
  documented_iff check_59a581020a34_17 e
example : tests check_59a581020a34_17 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第七条（节选）　自然保护区、禁猎区的划定和管理，按照国务院和自治区人民政府的有关规定办理。
转引依据与办理记录
-/
def check_0df778fd1941_7 : Rule :=
  ⟨"自然保护区、禁猎区的划定和管理，", "国务院和自治区人民政府的有关规定", "办理", .direct⟩
theorem rule_0df778fd1941_7 (e : Evidence) :
    documented check_0df778fd1941_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_0df778fd1941_7.matter = .yes ∧
      e.identified check_0df778fd1941_7.basis = .yes ∧ e.fits check_0df778fd1941_7.matter check_0df778fd1941_7.basis = .yes ∧
      condition check_0df778fd1941_7.mode e = true ∧ e.performed check_0df778fd1941_7.basis check_0df778fd1941_7.action = .yes :=
  documented_iff check_0df778fd1941_7 e
example : tests check_0df778fd1941_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
