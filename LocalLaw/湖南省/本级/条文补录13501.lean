import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第三十四条（节选）　公务员和事业单位工作人员招录，人力资源服务机构从事劳务派遣业务，境外人员来本省求职择业，在本省设立中外合资（合作）职业介绍机构、人才中介机构或者境外就业中介机构，依照有关法律、法规的规定执行。
转引依据与办理记录
-/
def check_06004adb6b71_34 : Rule :=
  ⟨"公务员和事业单位工作人员招录，人力资源服务机构从事劳务派遣业务，境外人员来本省求职择业，在本省设立中外合资（合作）职业介绍机构、人才中介机构或者境外就业中介机构，", "有关法律、法规的规定", "执行", .direct⟩
theorem rule_06004adb6b71_34 (e : Evidence) :
    documented check_06004adb6b71_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_06004adb6b71_34.matter = .yes ∧
      e.identified check_06004adb6b71_34.basis = .yes ∧ e.fits check_06004adb6b71_34.matter check_06004adb6b71_34.basis = .yes ∧
      condition check_06004adb6b71_34.mode e = true ∧ e.performed check_06004adb6b71_34.basis check_06004adb6b71_34.action = .yes :=
  documented_iff check_06004adb6b71_34 e
example : tests check_06004adb6b71_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五十九条（节选）　对在优化营商环境工作中做出突出贡献的国家公职人员，按照有关法律、法规给予奖励。
转引依据与办理记录
-/
def check_383ee5cc2574_59 : Rule :=
  ⟨"对在优化营商环境工作中做出突出贡献的国家公职人员，", "有关法律、法规", "给予奖励", .direct⟩
theorem rule_383ee5cc2574_59 (e : Evidence) :
    documented check_383ee5cc2574_59 e = true ↔ e.sameVersion = true ∧ e.inScope check_383ee5cc2574_59.matter = .yes ∧
      e.identified check_383ee5cc2574_59.basis = .yes ∧ e.fits check_383ee5cc2574_59.matter check_383ee5cc2574_59.basis = .yes ∧
      condition check_383ee5cc2574_59.mode e = true ∧ e.performed check_383ee5cc2574_59.basis check_383ee5cc2574_59.action = .yes :=
  documented_iff check_383ee5cc2574_59 e
example : tests check_383ee5cc2574_59 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第四条（节选）　驻县、自治县、不设区的市、市辖区的人民解放军选举县级人民代表大会代表，依照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》进行。
转引依据与办理记录
-/
def check_27397d0c188a_4 : Rule :=
  ⟨"驻县、自治县、不设区的市、市辖区的人民解放军选举县级人民代表大会代表，", "《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》", "进行", .direct⟩
theorem rule_27397d0c188a_4 (e : Evidence) :
    documented check_27397d0c188a_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_27397d0c188a_4.matter = .yes ∧
      e.identified check_27397d0c188a_4.basis = .yes ∧ e.fits check_27397d0c188a_4.matter check_27397d0c188a_4.basis = .yes ∧
      condition check_27397d0c188a_4.mode e = true ∧ e.performed check_27397d0c188a_4.basis check_27397d0c188a_4.action = .yes :=
  documented_iff check_27397d0c188a_4 e
example : tests check_27397d0c188a_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第六条（节选）　售出的商品出现质量问题，属于生产者或者销售该商品的其他经营者的责任的，经营者依照本规定对消费者承担商品修理、更换、退货责任后，有权依法向责任者追偿。
转引依据与办理记录
-/
def check_4ca434741c2d_6 : Rule :=
  ⟨"售出的商品出现质量问题，属于生产者或者销售该商品的其他经营者的责任的，经营者", "本规定", "对消费者承担商品修理、更换、退货责任后，有权依法向责任者追偿", .direct⟩
theorem rule_4ca434741c2d_6 (e : Evidence) :
    documented check_4ca434741c2d_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_4ca434741c2d_6.matter = .yes ∧
      e.identified check_4ca434741c2d_6.basis = .yes ∧ e.fits check_4ca434741c2d_6.matter check_4ca434741c2d_6.basis = .yes ∧
      condition check_4ca434741c2d_6.mode e = true ∧ e.performed check_4ca434741c2d_6.basis check_4ca434741c2d_6.action = .yes :=
  documented_iff check_4ca434741c2d_6 e
example : tests check_4ca434741c2d_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第七条（节选）　移民依法享有获得前期补偿、补助和后期扶持以及监督移民资金使用的权利，并按照法律、法规的规定和合同约定承担搬迁义务。
转引依据与办理记录
-/
def check_154248f7cd84_7 : Rule :=
  ⟨"移民依法享有获得前期补偿、补助和后期扶持以及监督移民资金使用的权利，并", "法律、法规的规定和合同约定", "承担搬迁义务", .direct⟩
theorem rule_154248f7cd84_7 (e : Evidence) :
    documented check_154248f7cd84_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_154248f7cd84_7.matter = .yes ∧
      e.identified check_154248f7cd84_7.basis = .yes ∧ e.fits check_154248f7cd84_7.matter check_154248f7cd84_7.basis = .yes ∧
      condition check_154248f7cd84_7.mode e = true ∧ e.performed check_154248f7cd84_7.basis check_154248f7cd84_7.action = .yes :=
  documented_iff check_154248f7cd84_7 e
example : tests check_154248f7cd84_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第三十五条（节选）　非农业建设经依法批准使用国有农场、林场、牧场、渔场土地，以及乡（镇）村公共设施、公益事业建设使用本集体经济组织以外的集体所有土地，可以参照征收农村集体所有土地补偿标准执行。
参照依据与可比性记录
-/
def check_291b9d3cfd4d_35 : Rule :=
  ⟨"非农业建设经依法批准使用国有农场、林场、牧场、渔场土地，以及乡（镇）村公共设施、公益事业建设使用本集体经济组织以外的集体所有土地，可以", "征收农村集体所有土地补偿标准", "执行", .reference⟩
theorem rule_291b9d3cfd4d_35 (e : Evidence) :
    documented check_291b9d3cfd4d_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_291b9d3cfd4d_35.matter = .yes ∧
      e.identified check_291b9d3cfd4d_35.basis = .yes ∧ e.fits check_291b9d3cfd4d_35.matter check_291b9d3cfd4d_35.basis = .yes ∧
      condition check_291b9d3cfd4d_35.mode e = true ∧ e.performed check_291b9d3cfd4d_35.basis check_291b9d3cfd4d_35.action = .yes :=
  documented_iff check_291b9d3cfd4d_35 e
example : tests check_291b9d3cfd4d_35 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第十条（节选）　居民委员会选举领导小组应将所提候选人名单张榜公布，经居民小组酝酿、协商，根据多数居民的意见，确定正式候选人名单，并在选举日前张榜公布。
转引依据与办理记录
-/
def check_6751b24836d2_10 : Rule :=
  ⟨"居民委员会选举领导小组应将所提候选人名单张榜公布，经居民小组酝酿、协商，", "多数居民的意见", "确定正式候选人名单，并在选举日前张榜公布", .direct⟩
theorem rule_6751b24836d2_10 (e : Evidence) :
    documented check_6751b24836d2_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_6751b24836d2_10.matter = .yes ∧
      e.identified check_6751b24836d2_10.basis = .yes ∧ e.fits check_6751b24836d2_10.matter check_6751b24836d2_10.basis = .yes ∧
      condition check_6751b24836d2_10.mode e = true ∧ e.performed check_6751b24836d2_10.basis check_6751b24836d2_10.action = .yes :=
  documented_iff check_6751b24836d2_10 e
example : tests check_6751b24836d2_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第四十六条（节选）　违反本办法规定，有必须招标的项目不招标、泄露标底、串通投标、评标委员会成员收受贿赂、中标人将中标项目转让给他人等违法行为的，依照《中华人民共和国招标投标法》的有关规定处理。
转引依据与办理记录
-/
def check_4067b4996b07_46 : Rule :=
  ⟨"违反本办法规定，有必须招标的项目不招标、泄露标底、串通投标、评标委员会成员收受贿赂、中标人将中标项目转让给他人等违法行为的，", "《中华人民共和国招标投标法》的有关规定", "处理", .direct⟩
theorem rule_4067b4996b07_46 (e : Evidence) :
    documented check_4067b4996b07_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_4067b4996b07_46.matter = .yes ∧
      e.identified check_4067b4996b07_46.basis = .yes ∧ e.fits check_4067b4996b07_46.matter check_4067b4996b07_46.basis = .yes ∧
      condition check_4067b4996b07_46.mode e = true ∧ e.performed check_4067b4996b07_46.basis check_4067b4996b07_46.action = .yes :=
  documented_iff check_4067b4996b07_46 e
example : tests check_4067b4996b07_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十三条（节选）　困难残疾人家庭按照省人民政府规定减免基本生活所用水、电、煤（天然）气、有线电视和宽带网络等费用。
转引依据与办理记录
-/
def check_8ff6bb81b949_33 : Rule :=
  ⟨"困难残疾人家庭", "省人民政府规定", "减免基本生活所用水、电、煤（天然）气、有线电视和宽带网络等费用", .direct⟩
theorem rule_8ff6bb81b949_33 (e : Evidence) :
    documented check_8ff6bb81b949_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_8ff6bb81b949_33.matter = .yes ∧
      e.identified check_8ff6bb81b949_33.basis = .yes ∧ e.fits check_8ff6bb81b949_33.matter check_8ff6bb81b949_33.basis = .yes ∧
      condition check_8ff6bb81b949_33.mode e = true ∧ e.performed check_8ff6bb81b949_33.basis check_8ff6bb81b949_33.action = .yes :=
  documented_iff check_8ff6bb81b949_33 e
example : tests check_8ff6bb81b949_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第三十七条（节选）　张家界市的桑植县、永定区、武陵源区参照本规定享受民族自治地方经济社会发展方面的优惠。
参照依据与可比性记录
-/
def check_643b93908dd5_37 : Rule :=
  ⟨"张家界市的桑植县、永定区、武陵源区", "本规定", "享受民族自治地方经济社会发展方面的优惠", .reference⟩
theorem rule_643b93908dd5_37 (e : Evidence) :
    documented check_643b93908dd5_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_643b93908dd5_37.matter = .yes ∧
      e.identified check_643b93908dd5_37.basis = .yes ∧ e.fits check_643b93908dd5_37.matter check_643b93908dd5_37.basis = .yes ∧
      condition check_643b93908dd5_37.mode e = true ∧ e.performed check_643b93908dd5_37.basis check_643b93908dd5_37.action = .yes :=
  documented_iff check_643b93908dd5_37 e
example : tests check_643b93908dd5_37 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第五条（节选）　森林、林木、林地经营单位或者森林防火区的乡镇人民政府、街道办事处根据森林资源现状和地理条件配备专职或者兼职护林员。
转引依据与办理记录
-/
def check_fed5621a1f4d_5 : Rule :=
  ⟨"森林、林木、林地经营单位或者森林防火区的乡镇人民政府、街道办事处", "森林资源现状和地理条件", "配备专职或者兼职护林员", .direct⟩
theorem rule_fed5621a1f4d_5 (e : Evidence) :
    documented check_fed5621a1f4d_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_fed5621a1f4d_5.matter = .yes ∧
      e.identified check_fed5621a1f4d_5.basis = .yes ∧ e.fits check_fed5621a1f4d_5.matter check_fed5621a1f4d_5.basis = .yes ∧
      condition check_fed5621a1f4d_5.mode e = true ∧ e.performed check_fed5621a1f4d_5.basis check_fed5621a1f4d_5.action = .yes :=
  documented_iff check_fed5621a1f4d_5 e
example : tests check_fed5621a1f4d_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第三十四条（节选）　在行政执法活动中，违反有关法律、法规规定的依照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_012111d661a3_34 : Rule :=
  ⟨"在行政执法活动中，违反有关法律、法规规定的", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_012111d661a3_34 (e : Evidence) :
    documented check_012111d661a3_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_012111d661a3_34.matter = .yes ∧
      e.identified check_012111d661a3_34.basis = .yes ∧ e.fits check_012111d661a3_34.matter check_012111d661a3_34.basis = .yes ∧
      condition check_012111d661a3_34.mode e = true ∧ e.performed check_012111d661a3_34.basis check_012111d661a3_34.action = .yes :=
  documented_iff check_012111d661a3_34 e
example : tests check_012111d661a3_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第三十条（节选）　长株潭三市以外的国家高新技术产业开发区，经省人民政府确定参照本条例执行。
参照依据与可比性记录
-/
def check_92f6502760a3_30 : Rule :=
  ⟨"长株潭三市以外的国家高新技术产业开发区，经省人民政府确定", "本条例", "执行", .reference⟩
theorem rule_92f6502760a3_30 (e : Evidence) :
    documented check_92f6502760a3_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_92f6502760a3_30.matter = .yes ∧
      e.identified check_92f6502760a3_30.basis = .yes ∧ e.fits check_92f6502760a3_30.matter check_92f6502760a3_30.basis = .yes ∧
      condition check_92f6502760a3_30.mode e = true ∧ e.performed check_92f6502760a3_30.basis check_92f6502760a3_30.action = .yes :=
  documented_iff check_92f6502760a3_30 e
example : tests check_92f6502760a3_30 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第十九条（节选）　对高新技术企业的行政事业性收费，县级以上人民政府及其有关部门在职权范围内，对属于本级的行政事业性收费收入，按照《湖南省非税收入管理条例》第十条规定的程序给予减免优惠。
转引依据与办理记录
-/
def check_416b856e0530_19 : Rule :=
  ⟨"对高新技术企业的行政事业性收费，县级以上人民政府及其有关部门在职权范围内，对属于本级的行政事业性收费收入，", "《湖南省非税收入管理条例》第十条规定的程序", "给予减免优惠", .direct⟩
theorem rule_416b856e0530_19 (e : Evidence) :
    documented check_416b856e0530_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_416b856e0530_19.matter = .yes ∧
      e.identified check_416b856e0530_19.basis = .yes ∧ e.fits check_416b856e0530_19.matter check_416b856e0530_19.basis = .yes ∧
      condition check_416b856e0530_19.mode e = true ∧ e.performed check_416b856e0530_19.basis check_416b856e0530_19.action = .yes :=
  documented_iff check_416b856e0530_19 e
example : tests check_416b856e0530_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十四条（节选）　本条例实施前已通车的高速公路未建设前款规定的系统和设施的，由高速公路经营者按照国家和省规定负责调剂或者补建。
转引依据与办理记录
-/
def check_d85874de50f2_14 : Rule :=
  ⟨"本条例实施前已通车的高速公路未建设前款规定的系统和设施的，由高速公路经营者", "国家和省规定", "负责调剂或者补建", .direct⟩
theorem rule_d85874de50f2_14 (e : Evidence) :
    documented check_d85874de50f2_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_d85874de50f2_14.matter = .yes ∧
      e.identified check_d85874de50f2_14.basis = .yes ∧ e.fits check_d85874de50f2_14.matter check_d85874de50f2_14.basis = .yes ∧
      condition check_d85874de50f2_14.mode e = true ∧ e.performed check_d85874de50f2_14.basis check_d85874de50f2_14.action = .yes :=
  documented_iff check_d85874de50f2_14 e
example : tests check_d85874de50f2_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
