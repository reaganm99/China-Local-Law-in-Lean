import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第十一条（节选）　申请登记时，登记机构尚未有权籍调查成果或者已有的权籍调查成果发生变化的，申请人应当提供权籍调查成果。
同一记录办理事项核对
-/
def check_adf5ac18c003_11 : Rule :=
  ⟨"申请登记时，登记机构尚未有权籍调查成果或者已有的权籍调查成果发生变化的，申请人应当", false, .actSupply, "权籍调查成果"⟩
theorem rule_adf5ac18c003_11 (e : Evidence) :
    review check_adf5ac18c003_11 e = .matched ↔ backed check_adf5ac18c003_11 e :=
  matched_iff check_adf5ac18c003_11 e
example : tests check_adf5ac18c003_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第十九条（节选）　依法利用国有建设用地建造房屋等建筑物、构筑物，可以申请国有建设用地使用权及房屋等建筑物、构筑物所有权登记。
同一记录可选事项核对
-/
def check_adf5ac18c003_19 : Rule :=
  ⟨"依法利用国有建设用地建造房屋等建筑物、构筑物，可以", true, .actApplyFor, "国有建设用地使用权及房屋等建筑物、构筑物所有权登记"⟩
theorem rule_adf5ac18c003_19 (e : Evidence) :
    review check_adf5ac18c003_19 e = .matched ↔ backed check_adf5ac18c003_19 e :=
  matched_iff check_adf5ac18c003_19 e
example : tests check_adf5ac18c003_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十条（节选）　依法使用集体建设用地建设房屋等建筑物、构筑物，可以申请集体建设用地使用权及房屋等建筑物、构筑物所有权登记。
同一记录可选事项核对
-/
def check_adf5ac18c003_30 : Rule :=
  ⟨"依法使用集体建设用地建设房屋等建筑物、构筑物，可以", true, .actApplyFor, "集体建设用地使用权及房屋等建筑物、构筑物所有权登记"⟩
theorem rule_adf5ac18c003_30 (e : Evidence) :
    review check_adf5ac18c003_30 e = .matched ↔ backed check_adf5ac18c003_30 e :=
  matched_iff check_adf5ac18c003_30 e
example : tests check_adf5ac18c003_30 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十二条（节选）　依法利用宅基地建造房屋等建筑物、构筑物的，可以申请宅基地使用权和房屋等建筑物、构筑物所有权首次登记。
同一记录可选事项核对
-/
def check_adf5ac18c003_32 : Rule :=
  ⟨"依法利用宅基地建造房屋等建筑物、构筑物的，可以", true, .actApplyFor, "宅基地使用权和房屋等建筑物、构筑物所有权首次登记"⟩
theorem rule_adf5ac18c003_32 (e : Evidence) :
    review check_adf5ac18c003_32 e = .matched ↔ backed check_adf5ac18c003_32 e :=
  matched_iff check_adf5ac18c003_32 e
example : tests check_adf5ac18c003_32 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第三十三条（节选）　因依法继承、分家析产、集体经济组织回购、集体经济组织成员之间买卖互换等情形导致宅基地使用权及房屋等建筑物、构筑物所有权发生转移，可以申请宅基地使用权和房屋等建筑物、构筑物所有权转移登记。
同一记录可选事项核对
-/
def check_adf5ac18c003_33 : Rule :=
  ⟨"因依法继承、分家析产、集体经济组织回购、集体经济组织成员之间买卖互换等情形导致宅基地使用权及房屋等建筑物、构筑物所有权发生转移，可以", true, .actApplyFor, "宅基地使用权和房屋等建筑物、构筑物所有权转移登记"⟩
theorem rule_adf5ac18c003_33 (e : Evidence) :
    review check_adf5ac18c003_33 e = .matched ↔ backed check_adf5ac18c003_33 e :=
  matched_iff check_adf5ac18c003_33 e
example : tests check_adf5ac18c003_33 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四十八条（节选）　已经办理预购商品房抵押权预告登记的，办理国有建设用地使用权和房屋所有权转移登记后，当事人应当申请抵押权预告登记转抵押权登记。
同一记录办理事项核对
-/
def check_adf5ac18c003_48 : Rule :=
  ⟨"已经办理预购商品房抵押权预告登记的，办理国有建设用地使用权和房屋所有权转移登记后，当事人应当", false, .actApplyFor, "抵押权预告登记转抵押权登记"⟩
theorem rule_adf5ac18c003_48 (e : Evidence) :
    review check_adf5ac18c003_48 e = .matched ↔ backed check_adf5ac18c003_48 e :=
  matched_iff check_adf5ac18c003_48 e
example : tests check_adf5ac18c003_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十四条（节选）　市、县级市、区人民政府及其教育行政部门应当落实国家和省普通中小学校建设标准，
同一记录办理事项核对
-/
def check_823bd5d3c5d8_14 : Rule :=
  ⟨"市、县级市、区人民政府及其教育行政部门应当", false, .actImplement, "国家和省普通中小学校建设标准"⟩
theorem rule_823bd5d3c5d8_14 (e : Evidence) :
    review check_823bd5d3c5d8_14 e = .matched ↔ backed check_823bd5d3c5d8_14 e :=
  matched_iff check_823bd5d3c5d8_14 e
example : tests check_823bd5d3c5d8_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十一条（节选）　市场主体应当遵守法律、法规和社会公德、商业道德，
同一记录办理事项核对
-/
def check_fdb5285a6d90_71 : Rule :=
  ⟨"市场主体应当", false, .actObserve, "法律、法规和社会公德、商业道德"⟩
theorem rule_fdb5285a6d90_71 (e : Evidence) :
    review check_fdb5285a6d90_71 e = .matched ↔ backed check_fdb5285a6d90_71 e :=
  matched_iff check_fdb5285a6d90_71 e
example : tests check_fdb5285a6d90_71 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第四十六条（节选）　实施低空飞行活动的单位或者个人应当遵守有关法律、法规和规章制度，
同一记录办理事项核对
-/
def check_87fabaf35add_46 : Rule :=
  ⟨"实施低空飞行活动的单位或者个人应当", false, .actObserve, "有关法律、法规和规章制度"⟩
theorem rule_87fabaf35add_46 (e : Evidence) :
    review check_87fabaf35add_46 e = .matched ↔ backed check_87fabaf35add_46 e :=
  matched_iff check_87fabaf35add_46 e
example : tests check_87fabaf35add_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第二十六条（节选）　居民住宅户外结算水表（含）至公共供水设施之间的自建供水设施经验收合格后应当移交供水企业统一管理和维护。
同一记录办理事项核对
-/
def check_6c0c2b241c1d_26 : Rule :=
  ⟨"居民住宅户外结算水表（含）至公共供水设施之间的自建供水设施经验收合格后应当", false, .actTransfer, "供水企业统一管理和维护"⟩
theorem rule_6c0c2b241c1d_26 (e : Evidence) :
    review check_6c0c2b241c1d_26 e = .matched ↔ backed check_6c0c2b241c1d_26 e :=
  matched_iff check_6c0c2b241c1d_26 e
example : tests check_6c0c2b241c1d_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十九条（节选）　税务部门应当提供优质纳税服务，
同一记录办理事项核对
-/
def check_f3e718aa6b43_39 : Rule :=
  ⟨"税务部门应当", false, .actSupply, "优质纳税服务"⟩
theorem rule_f3e718aa6b43_39 (e : Evidence) :
    review check_f3e718aa6b43_39 e = .matched ↔ backed check_f3e718aa6b43_39 e :=
  matched_iff check_f3e718aa6b43_39 e
example : tests check_f3e718aa6b43_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第二十八条（节选）　乘客应当遵守公共汽车乘车守则，
同一记录办理事项核对
-/
def check_2d1b19d5a5cd_28 : Rule :=
  ⟨"乘客应当", false, .actObserve, "公共汽车乘车守则"⟩
theorem rule_2d1b19d5a5cd_28 (e : Evidence) :
    review check_2d1b19d5a5cd_28 e = .matched ↔ backed check_2d1b19d5a5cd_28 e :=
  matched_iff check_2d1b19d5a5cd_28 e
example : tests check_2d1b19d5a5cd_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十四条（节选）　各类城市绿地、商店、饭店和其他人员密集的公共场所的管理者或者经营者有权禁止养犬人携犬进入，但应当设立明显标识。
同一记录办理事项核对
-/
def check_5109e43796b2_24 : Rule :=
  ⟨"各类城市绿地、商店、饭店和其他人员密集的公共场所的管理者或者经营者有权禁止养犬人携犬进入，但应当", false, .actCreate, "明显标识"⟩
theorem rule_5109e43796b2_24 (e : Evidence) :
    review check_5109e43796b2_24 e = .matched ↔ backed check_5109e43796b2_24 e :=
  matched_iff check_5109e43796b2_24 e
example : tests check_5109e43796b2_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第三十四条（节选）　广播、电视、报刊等新闻媒体，应当开展依法养犬、科学养犬、文明养犬的宣传教育工作。
同一记录办理事项核对
-/
def check_5109e43796b2_34 : Rule :=
  ⟨"广播、电视、报刊等新闻媒体，应当", false, .actCarryOut, "依法养犬、科学养犬、文明养犬的宣传教育工作"⟩
theorem rule_5109e43796b2_34 (e : Evidence) :
    review check_5109e43796b2_34 e = .matched ↔ backed check_5109e43796b2_34 e :=
  matched_iff check_5109e43796b2_34 e
example : tests check_5109e43796b2_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第十条（节选）　城市道路、居住区内道路、广场、公园绿地、风景名胜区等区域和城镇建成区内的公路应当设置功能照明设施。
同一记录办理事项核对
-/
def check_40e31bcb6950_10 : Rule :=
  ⟨"城市道路、居住区内道路、广场、公园绿地、风景名胜区等区域和城镇建成区内的公路应当", false, .actSetUp, "功能照明设施"⟩
theorem rule_40e31bcb6950_10 (e : Evidence) :
    review check_40e31bcb6950_10 e = .matched ↔ backed check_40e31bcb6950_10 e :=
  matched_iff check_40e31bcb6950_10 e
example : tests check_40e31bcb6950_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db59af1a3b
原文节选
第四条（节选）　工会开展劳动法律监督工作，应当遵循依法监督、依靠群众、客观公正、与有关部门密切合作的原则。
同一记录办理事项核对
-/
def check_1537a836cdbf_4 : Rule :=
  ⟨"工会开展劳动法律监督工作，应当", false, .actFollow, "依法监督、依靠群众、客观公正、与有关部门密切合作的原则"⟩
theorem rule_1537a836cdbf_4 (e : Evidence) :
    review check_1537a836cdbf_4 e = .matched ↔ backed check_1537a836cdbf_4 e :=
  matched_iff check_1537a836cdbf_4 e
example : tests check_1537a836cdbf_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十条（节选）　一类环卫公厕以及有条件的二类环卫公厕应当设置第三卫生间。
同一记录办理事项核对
-/
def check_c19bf90261c5_30 : Rule :=
  ⟨"一类环卫公厕以及有条件的二类环卫公厕应当", false, .actSetUp, "第三卫生间"⟩
theorem rule_c19bf90261c5_30 (e : Evidence) :
    review check_c19bf90261c5_30 e = .matched ↔ backed check_c19bf90261c5_30 e :=
  matched_iff check_c19bf90261c5_30 e
example : tests check_c19bf90261c5_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第二十四条（节选）　从事建筑垃圾水路运输的单位，应当遵守港务、海事、航道等相关法律、法规的规定，
同一记录办理事项核对
-/
def check_48608b8dc31b_24 : Rule :=
  ⟨"从事建筑垃圾水路运输的单位，应当", false, .actObserve, "港务、海事、航道等相关法律、法规的规定"⟩
theorem rule_48608b8dc31b_24 (e : Evidence) :
    review check_48608b8dc31b_24 e = .matched ↔ backed check_48608b8dc31b_24 e :=
  matched_iff check_48608b8dc31b_24 e
example : tests check_48608b8dc31b_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第五条（节选）　建设、勘察、设计、工程监理、施工及其他与建设工程安全生产有关的单位，应当遵守建设工程安全生产的法律、法规，
同一记录办理事项核对
-/
def check_ba9e1a2068c9_5 : Rule :=
  ⟨"建设、勘察、设计、工程监理、施工及其他与建设工程安全生产有关的单位，应当", false, .actObserve, "建设工程安全生产的法律、法规"⟩
theorem rule_ba9e1a2068c9_5 (e : Evidence) :
    review check_ba9e1a2068c9_5 e = .matched ↔ backed check_ba9e1a2068c9_5 e :=
  matched_iff check_ba9e1a2068c9_5 e
example : tests check_ba9e1a2068c9_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第七条（节选）　工程建设活动应当遵守有关建设工程安全生产的法律、法规，
同一记录办理事项核对
-/
def check_baea46f1855e_7 : Rule :=
  ⟨"工程建设活动应当", false, .actObserve, "有关建设工程安全生产的法律、法规"⟩
theorem rule_baea46f1855e_7 (e : Evidence) :
    review check_baea46f1855e_7 e = .matched ↔ backed check_baea46f1855e_7 e :=
  matched_iff check_baea46f1855e_7 e
example : tests check_baea46f1855e_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十四条（节选）　建设工程竣工验收后，建设单位应当设置永久性标牌，
同一记录办理事项核对
-/
def check_baea46f1855e_44 : Rule :=
  ⟨"建设工程竣工验收后，建设单位应当", false, .actSetUp, "永久性标牌"⟩
theorem rule_baea46f1855e_44 (e : Evidence) :
    review check_baea46f1855e_44 e = .matched ↔ backed check_baea46f1855e_44 e :=
  matched_iff check_baea46f1855e_44 e
example : tests check_baea46f1855e_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第八条（节选）　督学应当遵守教育督导的有关规定，
同一记录办理事项核对
-/
def check_a851c0dc8868_8 : Rule :=
  ⟨"督学应当", false, .actObserve, "教育督导的有关规定"⟩
theorem rule_a851c0dc8868_8 (e : Evidence) :
    review check_a851c0dc8868_8 e = .matched ↔ backed check_a851c0dc8868_8 e :=
  matched_iff check_a851c0dc8868_8 e
example : tests check_a851c0dc8868_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十二条（节选）　对隐蔽工程和可能存在安全风险的海绵城市设施区域，建设单位应当设置明显的警示标识。
同一记录办理事项核对
-/
def check_7af869af640b_22 : Rule :=
  ⟨"对隐蔽工程和可能存在安全风险的海绵城市设施区域，建设单位应当", false, .actSetUp, "明显的警示标识"⟩
theorem rule_7af869af640b_22 (e : Evidence) :
    review check_7af869af640b_22 e = .matched ↔ backed check_7af869af640b_22 e :=
  matched_iff check_7af869af640b_22 e
example : tests check_7af869af640b_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十三条（节选）　勘察、设计、施工、监理单位应当执行海绵城市建设有关技术规范、标准和合同等有关规定，
同一记录办理事项核对
-/
def check_7af869af640b_23 : Rule :=
  ⟨"勘察、设计、施工、监理单位应当", false, .actExecute, "海绵城市建设有关技术规范、标准和合同等有关规定"⟩
theorem rule_7af869af640b_23 (e : Evidence) :
    review check_7af869af640b_23 e = .matched ↔ backed check_7af869af640b_23 e :=
  matched_iff check_7af869af640b_23 e
example : tests check_7af869af640b_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第二十五条（节选）　瓶装燃气经营企业应当提供送瓶到户、换瓶接管、试气检漏等气瓶配送服务，
同一记录办理事项核对
-/
def check_4034f05c8b82_25 : Rule :=
  ⟨"瓶装燃气经营企业应当", false, .actSupply, "送瓶到户、换瓶接管、试气检漏等气瓶配送服务"⟩
theorem rule_4034f05c8b82_25 (e : Evidence) :
    review check_4034f05c8b82_25 e = .matched ↔ backed check_4034f05c8b82_25 e :=
  matched_iff check_4034f05c8b82_25 e
example : tests check_4034f05c8b82_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第二十三条（节选）　业主应当遵守管理规约、业主大会议事规则、业主大会和业主委员会依法作出的决定。
同一记录办理事项核对
-/
def check_0ff0fc08b1af_23 : Rule :=
  ⟨"业主应当", false, .actObserve, "管理规约、业主大会议事规则、业主大会和业主委员会依法作出的决定"⟩
theorem rule_0ff0fc08b1af_23 (e : Evidence) :
    review check_0ff0fc08b1af_23 e = .matched ↔ backed check_0ff0fc08b1af_23 e :=
  matched_iff check_0ff0fc08b1af_23 e
example : tests check_0ff0fc08b1af_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第三条（节选）　生态补偿应当遵循政府主导、社会参与，
同一记录办理事项核对
-/
def check_1699a8a9a1bc_3 : Rule :=
  ⟨"生态补偿应当", false, .actFollow, "政府主导、社会参与"⟩
theorem rule_1699a8a9a1bc_3 (e : Evidence) :
    review check_1699a8a9a1bc_3 e = .matched ↔ backed check_1699a8a9a1bc_3 e :=
  matched_iff check_1699a8a9a1bc_3 e
example : tests check_1699a8a9a1bc_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第十八条（节选）　电梯安装、改造、修理前，施工单位应当编制安全施工方案，
同一记录办理事项核对
-/
def check_899c1a097606_18 : Rule :=
  ⟨"电梯安装、改造、修理前，施工单位应当", false, .actPrepare, "安全施工方案"⟩
theorem rule_899c1a097606_18 (e : Evidence) :
    review check_899c1a097606_18 e = .matched ↔ backed check_899c1a097606_18 e :=
  matched_iff check_899c1a097606_18 e
example : tests check_899c1a097606_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第十一条（节选）　负有安全生产监督管理职责的部门应当建立健全安全生产风险隐患举报制度。
同一记录办理事项核对
-/
def check_db966d46a0bc_11 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当", false, .actBuildAndImprove, "安全生产风险隐患举报制度"⟩
theorem rule_db966d46a0bc_11 (e : Evidence) :
    review check_db966d46a0bc_11 e = .matched ↔ backed check_db966d46a0bc_11 e :=
  matched_iff check_db966d46a0bc_11 e
example : tests check_db966d46a0bc_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第二十八条（节选）　蠡湖景区应当实施雨污分流，
同一记录办理事项核对
-/
def check_1c39d13e45bf_28 : Rule :=
  ⟨"蠡湖景区应当", false, .actApply, "雨污分流"⟩
theorem rule_1c39d13e45bf_28 (e : Evidence) :
    review check_1c39d13e45bf_28 e = .matched ↔ backed check_1c39d13e45bf_28 e :=
  matched_iff check_1c39d13e45bf_28 e
example : tests check_1c39d13e45bf_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
