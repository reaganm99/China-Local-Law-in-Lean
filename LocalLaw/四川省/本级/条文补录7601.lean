import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十七条（节选）　自贸试验区应当优化口岸营商环境，
正向行为及其限定核对
-/
def check_ad3144615eaa_27 : Rule :=
  ⟨"自贸试验区", .duty, none, "优化", "口岸营商环境"⟩
theorem rule_ad3144615eaa_27 (e : Evidence) :
    review check_ad3144615eaa_27 e = .fulfilled ∨ review check_ad3144615eaa_27 e = .exercised ∨
      review check_ad3144615eaa_27 e = .prohibited ↔ occurred check_ad3144615eaa_27 e :=
  event_iff check_ad3144615eaa_27 e
example : tests check_ad3144615eaa_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十八条（节选）　自贸试验区应当发展专业化、国际化的法律服务，
正向行为及其限定核对
-/
def check_ad3144615eaa_48 : Rule :=
  ⟨"自贸试验区", .duty, none, "发展", "专业化、国际化的法律服务"⟩
theorem rule_ad3144615eaa_48 (e : Evidence) :
    review check_ad3144615eaa_48 e = .fulfilled ∨ review check_ad3144615eaa_48 e = .exercised ∨
      review check_ad3144615eaa_48 e = .prohibited ↔ occurred check_ad3144615eaa_48 e :=
  event_iff check_ad3144615eaa_48 e
example : tests check_ad3144615eaa_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第五条（节选）　天府新区应当承担起国家和省重大改革创新试点示范责任，
正向行为及其限定核对
-/
def check_58ca21d3338a_5 : Rule :=
  ⟨"天府新区", .duty, none, "承担", "起国家和省重大改革创新试点示范责任"⟩
theorem rule_58ca21d3338a_5 (e : Evidence) :
    review check_58ca21d3338a_5 e = .fulfilled ∨ review check_58ca21d3338a_5 e = .exercised ∨
      review check_58ca21d3338a_5 e = .prohibited ↔ occurred check_58ca21d3338a_5 e :=
  event_iff check_58ca21d3338a_5 e
example : tests check_58ca21d3338a_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十条（节选）　天府新区管委会应当优化机构编制资源配置，
正向行为及其限定核对
-/
def check_58ca21d3338a_10 : Rule :=
  ⟨"天府新区管委会", .duty, none, "优化", "机构编制资源配置"⟩
theorem rule_58ca21d3338a_10 (e : Evidence) :
    review check_58ca21d3338a_10 e = .fulfilled ∨ review check_58ca21d3338a_10 e = .exercised ∨
      review check_58ca21d3338a_10 e = .prohibited ↔ occurred check_58ca21d3338a_10 e :=
  event_iff check_58ca21d3338a_10 e
example : tests check_58ca21d3338a_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第四十一条（节选）　天府新区应当发展绿色建筑，
正向行为及其限定核对
-/
def check_58ca21d3338a_41 : Rule :=
  ⟨"天府新区", .duty, none, "发展", "绿色建筑"⟩
theorem rule_58ca21d3338a_41 (e : Evidence) :
    review check_58ca21d3338a_41 e = .fulfilled ∨ review check_58ca21d3338a_41 e = .exercised ∨
      review check_58ca21d3338a_41 e = .prohibited ↔ occurred check_58ca21d3338a_41 e :=
  event_iff check_58ca21d3338a_41 e
example : tests check_58ca21d3338a_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第三条（节选）　义务教育应当贯彻国家教育方针,实施素质教育,提高教育质量,使适龄儿童、少年在品德、智力、体质等方面全面发展,为培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人奠定基础。
正向行为及其限定核对
-/
def check_605d6b3b40ef_3 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家教育方针,实施素质教育,提高教育质量,使适龄儿童、少年在品德、智力、体质等方面全面发展,为培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人奠定基础"⟩
theorem rule_605d6b3b40ef_3 (e : Evidence) :
    review check_605d6b3b40ef_3 e = .fulfilled ∨ review check_605d6b3b40ef_3 e = .exercised ∨
      review check_605d6b3b40ef_3 e = .prohibited ↔ occurred check_605d6b3b40ef_3 e :=
  event_iff check_605d6b3b40ef_3 e
example : tests check_605d6b3b40ef_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第七条（节选）　地方各级人民代表大会代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_9dd5f7b353fc_7 : Rule :=
  ⟨"地方各级人民代表大会代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_9dd5f7b353fc_7 (e : Evidence) :
    review check_9dd5f7b353fc_7 e = .fulfilled ∨ review check_9dd5f7b353fc_7 e = .exercised ∨
      review check_9dd5f7b353fc_7 e = .prohibited ↔ occurred check_9dd5f7b353fc_7 e :=
  event_iff check_9dd5f7b353fc_7 e
example : tests check_9dd5f7b353fc_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十二条（节选）　各政党、各人民团体和选民或者代表推荐的代表候选人都应当列入代表候选人名单，
正向行为及其限定核对
-/
def check_9dd5f7b353fc_32 : Rule :=
  ⟨"各政党、各人民团体和选民或者代表推荐的代表候选人都", .duty, none, "列入", "代表候选人名单"⟩
theorem rule_9dd5f7b353fc_32 (e : Evidence) :
    review check_9dd5f7b353fc_32 e = .fulfilled ∨ review check_9dd5f7b353fc_32 e = .exercised ∨
      review check_9dd5f7b353fc_32 e = .prohibited ↔ occurred check_9dd5f7b353fc_32 e :=
  event_iff check_9dd5f7b353fc_32 e
example : tests check_9dd5f7b353fc_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第三十六条（节选）　高速公路和其他有条件联网的收费公路应当实行联网收费，
正向行为及其限定核对
-/
def check_2767d51d3de0_36 : Rule :=
  ⟨"高速公路和其他有条件联网的收费公路", .duty, none, "实行", "联网收费"⟩
theorem rule_2767d51d3de0_36 (e : Evidence) :
    review check_2767d51d3de0_36 e = .fulfilled ∨ review check_2767d51d3de0_36 e = .exercised ∨
      review check_2767d51d3de0_36 e = .prohibited ↔ occurred check_2767d51d3de0_36 e :=
  event_iff check_2767d51d3de0_36 e
example : tests check_2767d51d3de0_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十八条（节选）　农业科研单位、有关学校、农业技术推广机构应当加强联系合作，
正向行为及其限定核对
-/
def check_ad07597c7608_18 : Rule :=
  ⟨"农业科研单位、有关学校、农业技术推广机构", .duty, none, "加强", "联系合作"⟩
theorem rule_ad07597c7608_18 (e : Evidence) :
    review check_ad07597c7608_18 e = .fulfilled ∨ review check_ad07597c7608_18 e = .exercised ∨
      review check_ad07597c7608_18 e = .prohibited ↔ occurred check_ad07597c7608_18 e :=
  event_iff check_ad07597c7608_18 e
example : tests check_ad07597c7608_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十九条（节选）　推广的农业技术，应当具有先进性、适用性和安全性，
正向行为及其限定核对
-/
def check_ad07597c7608_19 : Rule :=
  ⟨"推广的农业技术，", .duty, none, "具有", "先进性、适用性和安全性"⟩
theorem rule_ad07597c7608_19 (e : Evidence) :
    review check_ad07597c7608_19 e = .fulfilled ∨ review check_ad07597c7608_19 e = .exercised ∨
      review check_ad07597c7608_19 e = .prohibited ↔ occurred check_ad07597c7608_19 e :=
  event_iff check_ad07597c7608_19 e
example : tests check_ad07597c7608_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第三条（节选）　农村土地承包采取农村集体经济组织内部的家庭承包方式，不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，可以采取招标、拍卖、公开协商等方式承包。
可选行为及其限定核对
-/
def check_80fe59cdfa5f_3 : Rule :=
  ⟨"农村土地承包采取农村集体经济组织内部的家庭承包方式，不宜采取家庭承包方式的荒山、荒沟、荒丘、荒滩等农村土地，", .option, none, "采取", "招标、拍卖、公开协商等方式承包"⟩
theorem rule_80fe59cdfa5f_3 (e : Evidence) :
    review check_80fe59cdfa5f_3 e = .fulfilled ∨ review check_80fe59cdfa5f_3 e = .exercised ∨
      review check_80fe59cdfa5f_3 e = .prohibited ↔ occurred check_80fe59cdfa5f_3 e :=
  event_iff check_80fe59cdfa5f_3 e
example : tests check_80fe59cdfa5f_3 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第四十六条（节选）　农村土地承包经营纠纷协商、调解、仲裁、诉讼期间，任何一方不得破坏纠纷土地的现状和生产条件，
禁止行为与对象同案核对
-/
def check_80fe59cdfa5f_46 : Rule :=
  ⟨"农村土地承包经营纠纷协商、调解、仲裁、诉讼期间，任何一方", .ban, none, "破坏", "纠纷土地的现状和生产条件"⟩
theorem rule_80fe59cdfa5f_46 (e : Evidence) :
    review check_80fe59cdfa5f_46 e = .fulfilled ∨ review check_80fe59cdfa5f_46 e = .exercised ∨
      review check_80fe59cdfa5f_46 e = .prohibited ↔ occurred check_80fe59cdfa5f_46 e :=
  event_iff check_80fe59cdfa5f_46 e
example : tests check_80fe59cdfa5f_46 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十九条（节选）　跨省输入继续饲养的动物抵达目的地后,货主应当进行隔离饲养观察,并在二十四小时内报告当地乡镇畜牧兽医站。
正向行为及其限定核对
-/
def check_971ca9ff90e5_29 : Rule :=
  ⟨"跨省输入继续饲养的动物抵达目的地后,货主", .duty, none, "进行", "隔离饲养观察,并在二十四小时内报告当地乡镇畜牧兽医站"⟩
theorem rule_971ca9ff90e5_29 (e : Evidence) :
    review check_971ca9ff90e5_29 e = .fulfilled ∨ review check_971ca9ff90e5_29 e = .exercised ∨
      review check_971ca9ff90e5_29 e = .prohibited ↔ occurred check_971ca9ff90e5_29 e :=
  event_iff check_971ca9ff90e5_29 e
example : tests check_971ca9ff90e5_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第七条（节选）　培训与培养经费应当纳入财政预算。
正向行为及其限定核对
-/
def check_e485c6895669_7 : Rule :=
  ⟨"培训与培养经费", .duty, none, "纳入", "财政预算"⟩
theorem rule_e485c6895669_7 (e : Evidence) :
    review check_e485c6895669_7 e = .fulfilled ∨ review check_e485c6895669_7 e = .exercised ∨
      review check_e485c6895669_7 e = .prohibited ↔ occurred check_e485c6895669_7 e :=
  event_iff check_e485c6895669_7 e
example : tests check_e485c6895669_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十七条（节选）　残疾人依法购买机动代步交通工具、参加驾驶培训、办理牌证手续、参加保险、上路驾驶等，有关部门应当给予便利和优惠照顾。
正向行为及其限定核对
-/
def check_37f5db8a9828_37 : Rule :=
  ⟨"残疾人依法购买机动代步交通工具、参加驾驶培训、办理牌证手续、参加保险、上路驾驶等，有关部门", .duty, none, "给予", "便利和优惠照顾"⟩
theorem rule_37f5db8a9828_37 (e : Evidence) :
    review check_37f5db8a9828_37 e = .fulfilled ∨ review check_37f5db8a9828_37 e = .exercised ∨
      review check_37f5db8a9828_37 e = .prohibited ↔ occurred check_37f5db8a9828_37 e :=
  event_iff check_37f5db8a9828_37 e
example : tests check_37f5db8a9828_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第八条（节选）　民办学校的名称应当符合有关法律、行政法规的规定并反映学校类别、层次和所在行政区域。
正向行为及其限定核对
-/
def check_2d6dc5288e99_8 : Rule :=
  ⟨"民办学校的名称", .duty, none, "符合", "有关法律、行政法规的规定并反映学校类别、层次和所在行政区域"⟩
theorem rule_2d6dc5288e99_8 (e : Evidence) :
    review check_2d6dc5288e99_8 e = .fulfilled ∨ review check_2d6dc5288e99_8 e = .exercised ∨
      review check_2d6dc5288e99_8 e = .prohibited ↔ occurred check_2d6dc5288e99_8 e :=
  event_iff check_2d6dc5288e99_8 e
example : tests check_2d6dc5288e99_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第七条（节选）　各级气象主管机构所属的气象台站的设置，由国家和省气象主管机构统一规划布局;其他气象台站的设置，应当符合气象行业规划布局。
正向行为及其限定核对
-/
def check_d23a15aa40df_7 : Rule :=
  ⟨"各级气象主管机构所属的气象台站的设置，由国家和省气象主管机构统一规划布局;其他气象台站的设置，", .duty, none, "符合", "气象行业规划布局"⟩
theorem rule_d23a15aa40df_7 (e : Evidence) :
    review check_d23a15aa40df_7 e = .fulfilled ∨ review check_d23a15aa40df_7 e = .exercised ∨
      review check_d23a15aa40df_7 e = .prohibited ↔ occurred check_d23a15aa40df_7 e :=
  event_iff check_d23a15aa40df_7 e
example : tests check_d23a15aa40df_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第二十二条（节选）　与防洪有关的水工程设施的所有者或者经营者应当承担相应的防洪责任，
正向行为及其限定核对
-/
def check_45377f78dd0a_22 : Rule :=
  ⟨"与防洪有关的水工程设施的所有者或者经营者", .duty, none, "承担", "相应的防洪责任"⟩
theorem rule_45377f78dd0a_22 (e : Evidence) :
    review check_45377f78dd0a_22 e = .fulfilled ∨ review check_45377f78dd0a_22 e = .exercised ∨
      review check_45377f78dd0a_22 e = .prohibited ↔ occurred check_45377f78dd0a_22 e :=
  event_iff check_45377f78dd0a_22 e
example : tests check_45377f78dd0a_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第七条（节选）　三星堆遗址的保护、管理经费，应当纳入省、德阳市、广汉市预算。
正向行为及其限定核对
-/
def check_510d09dfe268_7 : Rule :=
  ⟨"三星堆遗址的保护、管理经费，", .duty, none, "纳入", "省、德阳市、广汉市预算"⟩
theorem rule_510d09dfe268_7 (e : Evidence) :
    review check_510d09dfe268_7 e = .fulfilled ∨ review check_510d09dfe268_7 e = .exercised ∨
      review check_510d09dfe268_7 e = .prohibited ↔ occurred check_510d09dfe268_7 e :=
  event_iff check_510d09dfe268_7 e
example : tests check_510d09dfe268_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二十三条（节选）　德阳市、广汉市人民政府应当做好三星堆遗址保护区域内的生态环境保护、防震减灾，
正向行为及其限定核对
-/
def check_510d09dfe268_23 : Rule :=
  ⟨"德阳市、广汉市人民政府", .duty, none, "做好", "三星堆遗址保护区域内的生态环境保护、防震减灾"⟩
theorem rule_510d09dfe268_23 (e : Evidence) :
    review check_510d09dfe268_23 e = .fulfilled ∨ review check_510d09dfe268_23 e = .exercised ∨
      review check_510d09dfe268_23 e = .prohibited ↔ occurred check_510d09dfe268_23 e :=
  event_iff check_510d09dfe268_23 e
example : tests check_510d09dfe268_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十三条（节选）　生产者、销售者不得伪造产地，
禁止行为与对象同案核对
-/
def check_cbb4cd943c9c_23 : Rule :=
  ⟨"生产者、销售者", .ban, none, "伪造", "产地"⟩
theorem rule_cbb4cd943c9c_23 (e : Evidence) :
    review check_cbb4cd943c9c_23 e = .fulfilled ∨ review check_cbb4cd943c9c_23 e = .exercised ∨
      review check_cbb4cd943c9c_23 e = .prohibited ↔ occurred check_cbb4cd943c9c_23 e :=
  event_iff check_cbb4cd943c9c_23 e
example : tests check_cbb4cd943c9c_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_1760ab9b4aa8_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_1760ab9b4aa8_5 (e : Evidence) :
    review check_1760ab9b4aa8_5 e = .fulfilled ∨ review check_1760ab9b4aa8_5 e = .exercised ∨
      review check_1760ab9b4aa8_5 e = .prohibited ↔ occurred check_1760ab9b4aa8_5 e :=
  event_iff check_1760ab9b4aa8_5 e
example : tests check_1760ab9b4aa8_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第七条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_1760ab9b4aa8_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_1760ab9b4aa8_7 (e : Evidence) :
    review check_1760ab9b4aa8_7 e = .fulfilled ∨ review check_1760ab9b4aa8_7 e = .exercised ∨
      review check_1760ab9b4aa8_7 e = .prohibited ↔ occurred check_1760ab9b4aa8_7 e :=
  event_iff check_1760ab9b4aa8_7 e
example : tests check_1760ab9b4aa8_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第五十八条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_1760ab9b4aa8_58 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_1760ab9b4aa8_58 (e : Evidence) :
    review check_1760ab9b4aa8_58 e = .fulfilled ∨ review check_1760ab9b4aa8_58 e = .exercised ∨
      review check_1760ab9b4aa8_58 e = .prohibited ↔ occurred check_1760ab9b4aa8_58 e :=
  event_iff check_1760ab9b4aa8_58 e
example : tests check_1760ab9b4aa8_58 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第四十五条（节选）　主席团和代表依法书面联名提出的候选人具有同等法律地位，均应当列入候选人名单，
正向行为及其限定核对
-/
def check_9e9f764b8b56_45 : Rule :=
  ⟨"主席团和代表依法书面联名提出的候选人具有同等法律地位，均", .duty, none, "列入", "候选人名单"⟩
theorem rule_9e9f764b8b56_45 (e : Evidence) :
    review check_9e9f764b8b56_45 e = .fulfilled ∨ review check_9e9f764b8b56_45 e = .exercised ∨
      review check_9e9f764b8b56_45 e = .prohibited ↔ occurred check_9e9f764b8b56_45 e :=
  event_iff check_9e9f764b8b56_45 e
example : tests check_9e9f764b8b56_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601734c16c8eb1b45
原文节选
第五条（节选）　工商业联合会、企业联合会、企业家协会、行业协会、商会等应当加强行业自律，
正向行为及其限定核对
-/
def check_858059421c4d_5 : Rule :=
  ⟨"工商业联合会、企业联合会、企业家协会、行业协会、商会等", .duty, none, "加强", "行业自律"⟩
theorem rule_858059421c4d_5 (e : Evidence) :
    review check_858059421c4d_5 e = .fulfilled ∨ review check_858059421c4d_5 e = .exercised ∨
      review check_858059421c4d_5 e = .prohibited ↔ occurred check_858059421c4d_5 e :=
  event_iff check_858059421c4d_5 e
example : tests check_858059421c4d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第七条（节选）　传统村落的保护发展应当尊重村民意愿，
正向行为及其限定核对
-/
def check_2faf9ab3acd2_7 : Rule :=
  ⟨"传统村落的保护发展", .duty, none, "尊重", "村民意愿"⟩
theorem rule_2faf9ab3acd2_7 (e : Evidence) :
    review check_2faf9ab3acd2_7 e = .fulfilled ∨ review check_2faf9ab3acd2_7 e = .exercised ∨
      review check_2faf9ab3acd2_7 e = .prohibited ↔ occurred check_2faf9ab3acd2_7 e :=
  event_iff check_2faf9ab3acd2_7 e
example : tests check_2faf9ab3acd2_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第五条（节选）　供销合作社应当依法开展经营服务活动，
正向行为及其限定核对
-/
def check_cb02cc99a150_5 : Rule :=
  ⟨"供销合作社", .duty, (some "依法"), "开展", "经营服务活动"⟩
theorem rule_cb02cc99a150_5 (e : Evidence) :
    review check_cb02cc99a150_5 e = .fulfilled ∨ review check_cb02cc99a150_5 e = .exercised ∨
      review check_cb02cc99a150_5 e = .prohibited ↔ occurred check_cb02cc99a150_5 e :=
  event_iff check_cb02cc99a150_5 e
example : tests check_cb02cc99a150_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三条（节选）　科技成果转化活动受法律保护，任何单位和个人不得侵占他人合法权益，
禁止行为与对象同案核对
-/
def check_f0cd6d75015f_3 : Rule :=
  ⟨"科技成果转化活动受法律保护，任何单位和个人", .ban, none, "侵占", "他人合法权益"⟩
theorem rule_f0cd6d75015f_3 (e : Evidence) :
    review check_f0cd6d75015f_3 e = .fulfilled ∨ review check_f0cd6d75015f_3 e = .exercised ∨
      review check_f0cd6d75015f_3 e = .prohibited ↔ occurred check_f0cd6d75015f_3 e :=
  event_iff check_f0cd6d75015f_3 e
example : tests check_f0cd6d75015f_3 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十条（节选）　利用财政资金设立的应用类科技项目和其他相关科技项目，政府有关部门应当发挥企业在研究开发方向选择、项目实施和成果应用中的主导作用。
正向行为及其限定核对
-/
def check_f0cd6d75015f_30 : Rule :=
  ⟨"利用财政资金设立的应用类科技项目和其他相关科技项目，政府有关部门", .duty, none, "发挥", "企业在研究开发方向选择、项目实施和成果应用中的主导作用"⟩
theorem rule_f0cd6d75015f_30 (e : Evidence) :
    review check_f0cd6d75015f_30 e = .fulfilled ∨ review check_f0cd6d75015f_30 e = .exercised ∨
      review check_f0cd6d75015f_30 e = .prohibited ↔ occurred check_f0cd6d75015f_30 e :=
  event_iff check_f0cd6d75015f_30 e
example : tests check_f0cd6d75015f_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十六条（节选）　政府设立的公共图书馆应当设置少年儿童分馆或者少年儿童阅览室（区），
正向行为及其限定核对
-/
def check_34b61cae5968_26 : Rule :=
  ⟨"政府设立的公共图书馆", .duty, none, "设置", "少年儿童分馆或者少年儿童阅览室（区）"⟩
theorem rule_34b61cae5968_26 (e : Evidence) :
    review check_34b61cae5968_26 e = .fulfilled ∨ review check_34b61cae5968_26 e = .exercised ∨
      review check_34b61cae5968_26 e = .prohibited ↔ occurred check_34b61cae5968_26 e :=
  event_iff check_34b61cae5968_26 e
example : tests check_34b61cae5968_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第二十七条（节选）　政府设立的公共图书馆馆长应当具备相应的文化水平、专业知识和组织管理能力。
正向行为及其限定核对
-/
def check_34b61cae5968_27 : Rule :=
  ⟨"政府设立的公共图书馆馆长", .duty, none, "具备", "相应的文化水平、专业知识和组织管理能力"⟩
theorem rule_34b61cae5968_27 (e : Evidence) :
    review check_34b61cae5968_27 e = .fulfilled ∨ review check_34b61cae5968_27 e = .exercised ∨
      review check_34b61cae5968_27 e = .prohibited ↔ occurred check_34b61cae5968_27 e :=
  event_iff check_34b61cae5968_27 e
example : tests check_34b61cae5968_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第五十二条（节选）　活动开展地所在县（市、区）人民政府有关主管部门、乡镇人民政府、街道办事处以及公共场所管理单位，应当加强组织协调，
正向行为及其限定核对
-/
def check_82476df2b9e5_52 : Rule :=
  ⟨"活动开展地所在县（市、区）人民政府有关主管部门、乡镇人民政府、街道办事处以及公共场所管理单位，", .duty, none, "加强", "组织协调"⟩
theorem rule_82476df2b9e5_52 (e : Evidence) :
    review check_82476df2b9e5_52 e = .fulfilled ∨ review check_82476df2b9e5_52 e = .exercised ∨
      review check_82476df2b9e5_52 e = .prohibited ↔ occurred check_82476df2b9e5_52 e :=
  event_iff check_82476df2b9e5_52 e
example : tests check_82476df2b9e5_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六十条（节选）　地方各级人民政府应当加强对公共文化服务工作的监督检查，
正向行为及其限定核对
-/
def check_82476df2b9e5_60 : Rule :=
  ⟨"地方各级人民政府", .duty, none, "加强", "对公共文化服务工作的监督检查"⟩
theorem rule_82476df2b9e5_60 (e : Evidence) :
    review check_82476df2b9e5_60 e = .fulfilled ∨ review check_82476df2b9e5_60 e = .exercised ∨
      review check_82476df2b9e5_60 e = .prohibited ↔ occurred check_82476df2b9e5_60 e :=
  event_iff check_82476df2b9e5_60 e
example : tests check_82476df2b9e5_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十条（节选）　监事会由人数为三人至五人的单数监事组成，设监事长一名，监事会成员应当列席理事会会议。
正向行为及其限定核对
-/
def check_54a20cbc41e7_20 : Rule :=
  ⟨"监事会由人数为三人至五人的单数监事组成，设监事长一名，监事会成员", .duty, none, "列席", "理事会会议"⟩
theorem rule_54a20cbc41e7_20 (e : Evidence) :
    review check_54a20cbc41e7_20 e = .fulfilled ∨ review check_54a20cbc41e7_20 e = .exercised ∨
      review check_54a20cbc41e7_20 e = .prohibited ↔ occurred check_54a20cbc41e7_20 e :=
  event_iff check_54a20cbc41e7_20 e
example : tests check_54a20cbc41e7_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第十五条（节选）　经营者不得销售明知或者应知是实施了混淆行为的商品。
禁止行为与对象同案核对
-/
def check_4b3d5bda42de_15 : Rule :=
  ⟨"经营者", .ban, none, "销售", "明知或者应知是实施了混淆行为的商品"⟩
theorem rule_4b3d5bda42de_15 (e : Evidence) :
    review check_4b3d5bda42de_15 e = .fulfilled ∨ review check_4b3d5bda42de_15 e = .exercised ∨
      review check_4b3d5bda42de_15 e = .prohibited ↔ occurred check_4b3d5bda42de_15 e :=
  event_iff check_4b3d5bda42de_15 e
example : tests check_4b3d5bda42de_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd080ef1425d0
原文节选
第二十八条（节选）　国家安全机关加强国家安全教育基地建设，相关部门应当予以协助配合。
正向行为及其限定核对
-/
def check_32913db28e93_28 : Rule :=
  ⟨"国家安全机关加强国家安全教育基地建设，相关部门", .duty, none, "予以", "协助配合"⟩
theorem rule_32913db28e93_28 (e : Evidence) :
    review check_32913db28e93_28 e = .fulfilled ∨ review check_32913db28e93_28 e = .exercised ∨
      review check_32913db28e93_28 e = .prohibited ↔ occurred check_32913db28e93_28 e :=
  event_iff check_32913db28e93_28 e
example : tests check_32913db28e93_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第十一条（节选）　司法鉴定机构在本省行政区域内设立的分支机构，应当符合本条例第九条规定的条件，
正向行为及其限定核对
-/
def check_7268988f6dfc_11 : Rule :=
  ⟨"司法鉴定机构在本省行政区域内设立的分支机构，", .duty, none, "符合", "本条例第九条规定的条件"⟩
theorem rule_7268988f6dfc_11 (e : Evidence) :
    review check_7268988f6dfc_11 e = .fulfilled ∨ review check_7268988f6dfc_11 e = .exercised ∨
      review check_7268988f6dfc_11 e = .prohibited ↔ occurred check_7268988f6dfc_11 e :=
  event_iff check_7268988f6dfc_11 e
example : tests check_7268988f6dfc_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十五条（节选）　其土地监察机构和土地监察队主要负责人的任免，必须征得上一级国土资源行政主管部门的同意。
正向行为及其限定核对
-/
def check_adafe324f6f5_25 : Rule :=
  ⟨"其土地监察机构和土地监察队主要负责人的任免，", .duty, none, "征得", "上一级国土资源行政主管部门的同意"⟩
theorem rule_adafe324f6f5_25 (e : Evidence) :
    review check_adafe324f6f5_25 e = .fulfilled ∨ review check_adafe324f6f5_25 e = .exercised ∨
      review check_adafe324f6f5_25 e = .prohibited ↔ occurred check_adafe324f6f5_25 e :=
  event_iff check_adafe324f6f5_25 e
example : tests check_adafe324f6f5_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第九条（节选）　地方金融组织从事相关金融业务，应当符合《中华人民共和国公司法》《融资担保公司监督管理条例》等法律、行政法规，
正向行为及其限定核对
-/
def check_11fdf6b33132_9 : Rule :=
  ⟨"地方金融组织从事相关金融业务，", .duty, none, "符合", "《中华人民共和国公司法》《融资担保公司监督管理条例》等法律、行政法规"⟩
theorem rule_11fdf6b33132_9 (e : Evidence) :
    review check_11fdf6b33132_9 e = .fulfilled ∨ review check_11fdf6b33132_9 e = .exercised ∨
      review check_11fdf6b33132_9 e = .prohibited ↔ occurred check_11fdf6b33132_9 e :=
  event_iff check_11fdf6b33132_9 e
example : tests check_11fdf6b33132_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第九条（节选）　制定城市、村镇总体规划和国土综合开发重点区、经济开发区、农牧业区规划，应当进行区域地质环境勘查，
正向行为及其限定核对
-/
def check_875e9e82cd67_9 : Rule :=
  ⟨"制定城市、村镇总体规划和国土综合开发重点区、经济开发区、农牧业区规划，", .duty, none, "进行", "区域地质环境勘查"⟩
theorem rule_875e9e82cd67_9 (e : Evidence) :
    review check_875e9e82cd67_9 e = .fulfilled ∨ review check_875e9e82cd67_9 e = .exercised ∨
      review check_875e9e82cd67_9 e = .prohibited ↔ occurred check_875e9e82cd67_9 e :=
  event_iff check_875e9e82cd67_9 e
example : tests check_875e9e82cd67_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第十条（节选）　开发地热、矿泉水、地下水应当进行地质环境影响评价。
正向行为及其限定核对
-/
def check_875e9e82cd67_10 : Rule :=
  ⟨"开发地热、矿泉水、地下水", .duty, none, "进行", "地质环境影响评价"⟩
theorem rule_875e9e82cd67_10 (e : Evidence) :
    review check_875e9e82cd67_10 e = .fulfilled ∨ review check_875e9e82cd67_10 e = .exercised ∨
      review check_875e9e82cd67_10 e = .prohibited ↔ occurred check_875e9e82cd67_10 e :=
  event_iff check_875e9e82cd67_10 e
example : tests check_875e9e82cd67_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第十三条（节选）　勘查、开采矿产资源应当保护矿山地质环境，
正向行为及其限定核对
-/
def check_875e9e82cd67_13 : Rule :=
  ⟨"勘查、开采矿产资源", .duty, none, "保护", "矿山地质环境"⟩
theorem rule_875e9e82cd67_13 (e : Evidence) :
    review check_875e9e82cd67_13 e = .fulfilled ∨ review check_875e9e82cd67_13 e = .exercised ∨
      review check_875e9e82cd67_13 e = .prohibited ↔ occurred check_875e9e82cd67_13 e :=
  event_iff check_875e9e82cd67_13 e
example : tests check_875e9e82cd67_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第二十五条（节选）　承担地质灾害防治工程勘查、设计、施工及监理的单位，应当具备国家规定的资质条件，
正向行为及其限定核对
-/
def check_875e9e82cd67_25 : Rule :=
  ⟨"承担地质灾害防治工程勘查、设计、施工及监理的单位，", .duty, none, "具备", "国家规定的资质条件"⟩
theorem rule_875e9e82cd67_25 (e : Evidence) :
    review check_875e9e82cd67_25 e = .fulfilled ∨ review check_875e9e82cd67_25 e = .exercised ∨
      review check_875e9e82cd67_25 e = .prohibited ↔ occurred check_875e9e82cd67_25 e :=
  event_iff check_875e9e82cd67_25 e
example : tests check_875e9e82cd67_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十五条（节选）　城镇园林绿地建设应当具有市容美化、防灾避险功能，
正向行为及其限定核对
-/
def check_3b3cf57934b0_25 : Rule :=
  ⟨"城镇园林绿地建设", .duty, none, "具有", "市容美化、防灾避险功能"⟩
theorem rule_3b3cf57934b0_25 (e : Evidence) :
    review check_3b3cf57934b0_25 e = .fulfilled ∨ review check_3b3cf57934b0_25 e = .exercised ∨
      review check_3b3cf57934b0_25 e = .prohibited ↔ occurred check_3b3cf57934b0_25 e :=
  event_iff check_3b3cf57934b0_25 e
example : tests check_3b3cf57934b0_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第五十一条（节选）　在城市、镇规划区内的集体建设用地上进行乡镇企业、乡村公共设施和公益事业建设，以及农村社区住宅建设，应当符合城市规划或者镇规划，
正向行为及其限定核对
-/
def check_8797dac80494_51 : Rule :=
  ⟨"在城市、镇规划区内的集体建设用地上进行乡镇企业、乡村公共设施和公益事业建设，以及农村社区住宅建设，", .duty, none, "符合", "城市规划或者镇规划"⟩
theorem rule_8797dac80494_51 (e : Evidence) :
    review check_8797dac80494_51 e = .fulfilled ∨ review check_8797dac80494_51 e = .exercised ∨
      review check_8797dac80494_51 e = .prohibited ↔ occurred check_8797dac80494_51 e :=
  event_iff check_8797dac80494_51 e
example : tests check_8797dac80494_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第六十五条（节选）　省域城镇体系规划、州域城镇体系规划，城市、镇总体规划的组织编制机关应当组织有关部门和专家或者委托城乡规划编制单位对规划实施情况每五年至少进行一次评估。
正向行为及其限定核对
-/
def check_8797dac80494_65 : Rule :=
  ⟨"省域城镇体系规划、州域城镇体系规划，城市、镇总体规划的组织编制机关", .duty, none, "组织", "有关部门和专家或者委托城乡规划编制单位对规划实施情况每五年至少进行一次评估"⟩
theorem rule_8797dac80494_65 (e : Evidence) :
    review check_8797dac80494_65 e = .fulfilled ∨ review check_8797dac80494_65 e = .exercised ∨
      review check_8797dac80494_65 e = .prohibited ↔ occurred check_8797dac80494_65 e :=
  event_iff check_8797dac80494_65 e
example : tests check_8797dac80494_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第五十一条（节选）　供水企业管网漏失率、供水产销差率以及水厂自用水率应当符合国家标准或者行业标准，
正向行为及其限定核对
-/
def check_c9d1e62c7bd2_51 : Rule :=
  ⟨"供水企业管网漏失率、供水产销差率以及水厂自用水率", .duty, none, "符合", "国家标准或者行业标准"⟩
theorem rule_c9d1e62c7bd2_51 (e : Evidence) :
    review check_c9d1e62c7bd2_51 e = .fulfilled ∨ review check_c9d1e62c7bd2_51 e = .exercised ∨
      review check_c9d1e62c7bd2_51 e = .prohibited ↔ occurred check_c9d1e62c7bd2_51 e :=
  event_iff check_c9d1e62c7bd2_51 e
example : tests check_c9d1e62c7bd2_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第十五条（节选）　城市生产绿地应当适应城市园林绿化建设的需要，
正向行为及其限定核对
-/
def check_69c6da57150c_15 : Rule :=
  ⟨"城市生产绿地", .duty, none, "适应", "城市园林绿化建设的需要"⟩
theorem rule_69c6da57150c_15 (e : Evidence) :
    review check_69c6da57150c_15 e = .fulfilled ∨ review check_69c6da57150c_15 e = .exercised ∨
      review check_69c6da57150c_15 e = .prohibited ↔ occurred check_69c6da57150c_15 e :=
  event_iff check_69c6da57150c_15 e
example : tests check_69c6da57150c_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十条（节选）　城镇污水集中处理设施及配套管网已覆盖的区域内，不得新建化粪池及相关活性污泥截污池、塘，
禁止行为与对象同案核对
-/
def check_54a1352e089c_10 : Rule :=
  ⟨"城镇污水集中处理设施及配套管网已覆盖的区域内，", .ban, none, "新建", "化粪池及相关活性污泥截污池、塘"⟩
theorem rule_54a1352e089c_10 (e : Evidence) :
    review check_54a1352e089c_10 e = .fulfilled ∨ review check_54a1352e089c_10 e = .exercised ∨
      review check_54a1352e089c_10 e = .prohibited ↔ occurred check_54a1352e089c_10 e :=
  event_iff check_54a1352e089c_10 e
example : tests check_54a1352e089c_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十八条（节选）　具有国家统一法律职业资格或者曾经取得基层法律服务工作资格的人员，符合本条例第十七条第一项、第二项、第三项、第六项规定的，可以申请基层法律服务工作者执业。
可选行为及其限定核对
-/
def check_fa60f12b1b44_18 : Rule :=
  ⟨"具有国家统一法律职业资格或者曾经取得基层法律服务工作资格的人员，符合本条例第十七条第一项、第二项、第三项、第六项规定的，", .option, none, "申请", "基层法律服务工作者执业"⟩
theorem rule_fa60f12b1b44_18 (e : Evidence) :
    review check_fa60f12b1b44_18 e = .fulfilled ∨ review check_fa60f12b1b44_18 e = .exercised ∨
      review check_fa60f12b1b44_18 e = .prohibited ↔ occurred check_fa60f12b1b44_18 e :=
  event_iff check_fa60f12b1b44_18 e
example : tests check_fa60f12b1b44_18 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第十九条（节选）　移民安置工程规划设计应当达到初步设计深度，
正向行为及其限定核对
-/
def check_eec87d4dc73c_19 : Rule :=
  ⟨"移民安置工程规划设计", .duty, none, "达到", "初步设计深度"⟩
theorem rule_eec87d4dc73c_19 (e : Evidence) :
    review check_eec87d4dc73c_19 e = .fulfilled ∨ review check_eec87d4dc73c_19 e = .exercised ∨
      review check_eec87d4dc73c_19 e = .prohibited ↔ occurred check_eec87d4dc73c_19 e :=
  event_iff check_eec87d4dc73c_19 e
example : tests check_eec87d4dc73c_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第三十七条（节选）　大熊猫国家公园自然生态系统修复应当编制修复规划或者实施方案，
正向行为及其限定核对
-/
def check_a918762fe453_37 : Rule :=
  ⟨"大熊猫国家公园自然生态系统修复", .duty, none, "编制", "修复规划或者实施方案"⟩
theorem rule_a918762fe453_37 (e : Evidence) :
    review check_a918762fe453_37 e = .fulfilled ∨ review check_a918762fe453_37 e = .exercised ∨
      review check_a918762fe453_37 e = .prohibited ↔ occurred check_a918762fe453_37 e :=
  event_iff check_a918762fe453_37 e
example : tests check_a918762fe453_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二十九条（节选）　餐饮场所应当采用安全可靠的管道输送燃料，
正向行为及其限定核对
-/
def check_57de30009e03_29 : Rule :=
  ⟨"餐饮场所", .duty, none, "采用", "安全可靠的管道输送燃料"⟩
theorem rule_57de30009e03_29 (e : Evidence) :
    review check_57de30009e03_29 e = .fulfilled ∨ review check_57de30009e03_29 e = .exercised ∨
      review check_57de30009e03_29 e = .prohibited ↔ occurred check_57de30009e03_29 e :=
  event_iff check_57de30009e03_29 e
example : tests check_57de30009e03_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第七条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_41b71eea06fb_7 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_41b71eea06fb_7 (e : Evidence) :
    review check_41b71eea06fb_7 e = .fulfilled ∨ review check_41b71eea06fb_7 e = .exercised ∨
      review check_41b71eea06fb_7 e = .prohibited ↔ occurred check_41b71eea06fb_7 e :=
  event_iff check_41b71eea06fb_7 e
example : tests check_41b71eea06fb_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第三十六条（节选）　公共就业创业服务管理机构和基层公共就业创业服务平台不得从事经营性活动。
禁止行为与对象同案核对
-/
def check_d6911ad3f3a7_36 : Rule :=
  ⟨"公共就业创业服务管理机构和基层公共就业创业服务平台", .ban, none, "从事", "经营性活动"⟩
theorem rule_d6911ad3f3a7_36 (e : Evidence) :
    review check_d6911ad3f3a7_36 e = .fulfilled ∨ review check_d6911ad3f3a7_36 e = .exercised ∨
      review check_d6911ad3f3a7_36 e = .prohibited ↔ occurred check_d6911ad3f3a7_36 e :=
  event_iff check_d6911ad3f3a7_36 e
example : tests check_d6911ad3f3a7_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第九条（节选）　省和相关市（州）、县（市、区）人民政府应当保护修缮并合理利用古戏台等川剧演出场所、设施，
正向行为及其限定核对
-/
def check_4f733ee067d6_9 : Rule :=
  ⟨"省和相关市（州）、县（市、区）人民政府", .duty, none, "保护", "修缮并合理利用古戏台等川剧演出场所、设施"⟩
theorem rule_4f733ee067d6_9 (e : Evidence) :
    review check_4f733ee067d6_9 e = .fulfilled ∨ review check_4f733ee067d6_9 e = .exercised ∨
      review check_4f733ee067d6_9 e = .prohibited ↔ occurred check_4f733ee067d6_9 e :=
  event_iff check_4f733ee067d6_9 e
example : tests check_4f733ee067d6_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第二十三条（节选）　从事建筑的各方当事人，应当参照示范文本签订合同。
正向行为及其限定核对
-/
def check_c7d575a98049_23 : Rule :=
  ⟨"从事建筑的各方当事人，", .duty, none, "参照", "示范文本签订合同"⟩
theorem rule_c7d575a98049_23 (e : Evidence) :
    review check_c7d575a98049_23 e = .fulfilled ∨ review check_c7d575a98049_23 e = .exercised ∨
      review check_c7d575a98049_23 e = .prohibited ↔ occurred check_c7d575a98049_23 e :=
  event_iff check_c7d575a98049_23 e
example : tests check_c7d575a98049_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第四十二条（节选）　建筑施工应当贯彻安全第一、预防为主的方针，
正向行为及其限定核对
-/
def check_c7d575a98049_42 : Rule :=
  ⟨"建筑施工", .duty, none, "贯彻", "安全第一、预防为主的方针"⟩
theorem rule_c7d575a98049_42 (e : Evidence) :
    review check_c7d575a98049_42 e = .fulfilled ∨ review check_c7d575a98049_42 e = .exercised ∨
      review check_c7d575a98049_42 e = .prohibited ↔ occurred check_c7d575a98049_42 e :=
  event_iff check_c7d575a98049_42 e
example : tests check_c7d575a98049_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十五条（节选）　建设单位和勘察、设计单位应当严格执行国家和省抗震设防强制性标准以及有关规定。
正向行为及其限定核对
-/
def check_0173abf23bc5_25 : Rule :=
  ⟨"建设单位和勘察、设计单位", .duty, (some "严格"), "执行", "国家和省抗震设防强制性标准以及有关规定"⟩
theorem rule_0173abf23bc5_25 (e : Evidence) :
    review check_0173abf23bc5_25 e = .fulfilled ∨ review check_0173abf23bc5_25 e = .exercised ∨
      review check_0173abf23bc5_25 e = .prohibited ↔ occurred check_0173abf23bc5_25 e :=
  event_iff check_0173abf23bc5_25 e
example : tests check_0173abf23bc5_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第二十四条（节选）　各级各类学校应当加强学校内部教育教学监督，
正向行为及其限定核对
-/
def check_caffaa55116a_24 : Rule :=
  ⟨"各级各类学校", .duty, none, "加强", "学校内部教育教学监督"⟩
theorem rule_caffaa55116a_24 (e : Evidence) :
    review check_caffaa55116a_24 e = .fulfilled ∨ review check_caffaa55116a_24 e = .exercised ∨
      review check_caffaa55116a_24 e = .prohibited ↔ occurred check_caffaa55116a_24 e :=
  event_iff check_caffaa55116a_24 e
example : tests check_caffaa55116a_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第十六条（节选）　在市（州）、县（市、区）人民政府依法划定的限制区域外，交通、能源、水利、港口等重点建设工程项目应当使用散装水泥。
正向行为及其限定核对
-/
def check_94f90ffcbcdb_16 : Rule :=
  ⟨"在市（州）、县（市、区）人民政府依法划定的限制区域外，交通、能源、水利、港口等重点建设工程项目", .duty, none, "使用", "散装水泥"⟩
theorem rule_94f90ffcbcdb_16 (e : Evidence) :
    review check_94f90ffcbcdb_16 e = .fulfilled ∨ review check_94f90ffcbcdb_16 e = .exercised ∨
      review check_94f90ffcbcdb_16 e = .prohibited ↔ occurred check_94f90ffcbcdb_16 e :=
  event_iff check_94f90ffcbcdb_16 e
example : tests check_94f90ffcbcdb_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第二十五条（节选）　散装水泥、预拌混凝土和预拌砂浆专用车辆装载水泥、混凝土和砂浆，应当符合核定载重量进行标准装载，
正向行为及其限定核对
-/
def check_94f90ffcbcdb_25 : Rule :=
  ⟨"散装水泥、预拌混凝土和预拌砂浆专用车辆装载水泥、混凝土和砂浆，", .duty, none, "符合", "核定载重量进行标准装载"⟩
theorem rule_94f90ffcbcdb_25 (e : Evidence) :
    review check_94f90ffcbcdb_25 e = .fulfilled ∨ review check_94f90ffcbcdb_25 e = .exercised ∨
      review check_94f90ffcbcdb_25 e = .prohibited ↔ occurred check_94f90ffcbcdb_25 e :=
  event_iff check_94f90ffcbcdb_25 e
example : tests check_94f90ffcbcdb_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十九条（节选）　教职员工应当尊重未成年人人格尊严，
正向行为及其限定核对
-/
def check_fc14fff78fca_29 : Rule :=
  ⟨"教职员工", .duty, none, "尊重", "未成年人人格尊严"⟩
theorem rule_fc14fff78fca_29 (e : Evidence) :
    review check_fc14fff78fca_29 e = .fulfilled ∨ review check_fc14fff78fca_29 e = .exercised ∨
      review check_fc14fff78fca_29 e = .prohibited ↔ occurred check_fc14fff78fca_29 e :=
  event_iff check_fc14fff78fca_29 e
example : tests check_fc14fff78fca_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第五条（节选）　机关运行保障应当实行统一项目、统一标准、资源共享，
正向行为及其限定核对
-/
def check_95d83ec817d1_5 : Rule :=
  ⟨"机关运行保障", .duty, none, "实行", "统一项目、统一标准、资源共享"⟩
theorem rule_95d83ec817d1_5 (e : Evidence) :
    review check_95d83ec817d1_5 e = .fulfilled ∨ review check_95d83ec817d1_5 e = .exercised ∨
      review check_95d83ec817d1_5 e = .prohibited ↔ occurred check_95d83ec817d1_5 e :=
  event_iff check_95d83ec817d1_5 e
example : tests check_95d83ec817d1_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第四条（节选）　开展村务公开工作的经费应当纳入同级财政预算。
正向行为及其限定核对
-/
def check_818dbe345820_4 : Rule :=
  ⟨"开展村务公开工作的经费", .duty, none, "纳入", "同级财政预算"⟩
theorem rule_818dbe345820_4 (e : Evidence) :
    review check_818dbe345820_4 e = .fulfilled ∨ review check_818dbe345820_4 e = .exercised ∨
      review check_818dbe345820_4 e = .prohibited ↔ occurred check_818dbe345820_4 e :=
  event_iff check_818dbe345820_4 e
example : tests check_818dbe345820_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十七条（节选）　建设项目施工中，不得妨碍交通、工农业生产，
禁止行为与对象同案核对
-/
def check_2ae89507143a_27 : Rule :=
  ⟨"建设项目施工中，", .ban, none, "妨碍", "交通、工农业生产"⟩
theorem rule_2ae89507143a_27 (e : Evidence) :
    review check_2ae89507143a_27 e = .fulfilled ∨ review check_2ae89507143a_27 e = .exercised ∨
      review check_2ae89507143a_27 e = .prohibited ↔ occurred check_2ae89507143a_27 e :=
  event_iff check_2ae89507143a_27 e
example : tests check_2ae89507143a_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十五条（节选）　县、乡（镇）人民政府应当保护村镇饮用水源，
正向行为及其限定核对
-/
def check_2ae89507143a_35 : Rule :=
  ⟨"县、乡（镇）人民政府", .duty, none, "保护", "村镇饮用水源"⟩
theorem rule_2ae89507143a_35 (e : Evidence) :
    review check_2ae89507143a_35 e = .fulfilled ∨ review check_2ae89507143a_35 e = .exercised ∨
      review check_2ae89507143a_35 e = .prohibited ↔ occurred check_2ae89507143a_35 e :=
  event_iff check_2ae89507143a_35 e
example : tests check_2ae89507143a_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十六条（节选）　任何单位和个人不得占用村镇规划所确定的公共绿地、苗圃，
禁止行为与对象同案核对
-/
def check_2ae89507143a_36 : Rule :=
  ⟨"任何单位和个人", .ban, none, "占用", "村镇规划所确定的公共绿地、苗圃"⟩
theorem rule_2ae89507143a_36 (e : Evidence) :
    review check_2ae89507143a_36 e = .fulfilled ∨ review check_2ae89507143a_36 e = .exercised ∨
      review check_2ae89507143a_36 e = .prohibited ↔ occurred check_2ae89507143a_36 e :=
  event_iff check_2ae89507143a_36 e
example : tests check_2ae89507143a_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十七条（节选）　土葬改革区所在地的县（市、区）人民政府应当合理规划土葬用地。
正向行为及其限定核对
-/
def check_9ebfc8ee6000_17 : Rule :=
  ⟨"土葬改革区所在地的县（市、区）人民政府", .duty, (some "合理"), "规划", "土葬用地"⟩
theorem rule_9ebfc8ee6000_17 (e : Evidence) :
    review check_9ebfc8ee6000_17 e = .fulfilled ∨ review check_9ebfc8ee6000_17 e = .exercised ∨
      review check_9ebfc8ee6000_17 e = .prohibited ↔ occurred check_9ebfc8ee6000_17 e :=
  event_iff check_9ebfc8ee6000_17 e
example : tests check_9ebfc8ee6000_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第四十四条（节选）　县级航务海事管理机构应当加强对通航水域的巡查、监督，
正向行为及其限定核对
-/
def check_034771c40f9d_44 : Rule :=
  ⟨"县级航务海事管理机构", .duty, none, "加强", "对通航水域的巡查、监督"⟩
theorem rule_034771c40f9d_44 (e : Evidence) :
    review check_034771c40f9d_44 e = .fulfilled ∨ review check_034771c40f9d_44 e = .exercised ∨
      review check_034771c40f9d_44 e = .prohibited ↔ occurred check_034771c40f9d_44 e :=
  event_iff check_034771c40f9d_44 e
example : tests check_034771c40f9d_44 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十二条（节选）　市（州）、县（市、区）人民政府水行政主管部门应当保护本行政区域内各类水利工程，
正向行为及其限定核对
-/
def check_1ef748246169_12 : Rule :=
  ⟨"市（州）、县（市、区）人民政府水行政主管部门", .duty, none, "保护", "本行政区域内各类水利工程"⟩
theorem rule_1ef748246169_12 (e : Evidence) :
    review check_1ef748246169_12 e = .fulfilled ∨ review check_1ef748246169_12 e = .exercised ∨
      review check_1ef748246169_12 e = .prohibited ↔ occurred check_1ef748246169_12 e :=
  event_iff check_1ef748246169_12 e
example : tests check_1ef748246169_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十六条（节选）　水利工程管理单位的主要负责人、管理人员和技术（操作）人员应当具备相应的管理能力和专业知识。
正向行为及其限定核对
-/
def check_1ef748246169_16 : Rule :=
  ⟨"水利工程管理单位的主要负责人、管理人员和技术（操作）人员", .duty, none, "具备", "相应的管理能力和专业知识"⟩
theorem rule_1ef748246169_16 (e : Evidence) :
    review check_1ef748246169_16 e = .fulfilled ∨ review check_1ef748246169_16 e = .exercised ∨
      review check_1ef748246169_16 e = .prohibited ↔ occurred check_1ef748246169_16 e :=
  event_iff check_1ef748246169_16 e
example : tests check_1ef748246169_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第十五条（节选）　水文监测所使用的专用技术装备应当符合国家规定的技术要求，
正向行为及其限定核对
-/
def check_4a58e0a5b1a2_15 : Rule :=
  ⟨"水文监测所使用的专用技术装备", .duty, none, "符合", "国家规定的技术要求"⟩
theorem rule_4a58e0a5b1a2_15 (e : Evidence) :
    review check_4a58e0a5b1a2_15 e = .fulfilled ∨ review check_4a58e0a5b1a2_15 e = .exercised ∨
      review check_4a58e0a5b1a2_15 e = .prohibited ↔ occurred check_4a58e0a5b1a2_15 e :=
  event_iff check_4a58e0a5b1a2_15 e
example : tests check_4a58e0a5b1a2_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第十七条（节选）　航道建设应当贯彻水资源综合利用原则，
正向行为及其限定核对
-/
def check_5395ba9b949f_17 : Rule :=
  ⟨"航道建设", .duty, none, "贯彻", "水资源综合利用原则"⟩
theorem rule_5395ba9b949f_17 (e : Evidence) :
    review check_5395ba9b949f_17 e = .fulfilled ∨ review check_5395ba9b949f_17 e = .exercised ∨
      review check_5395ba9b949f_17 e = .prohibited ↔ occurred check_5395ba9b949f_17 e :=
  event_iff check_5395ba9b949f_17 e
example : tests check_5395ba9b949f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第二十五条（节选）　从事河道采砂的单位或者个人，应当依法缴纳河道砂石资源费。
正向行为及其限定核对
-/
def check_eed328498255_25 : Rule :=
  ⟨"从事河道采砂的单位或者个人，", .duty, (some "依法"), "缴纳", "河道砂石资源费"⟩
theorem rule_eed328498255_25 (e : Evidence) :
    review check_eed328498255_25 e = .fulfilled ∨ review check_eed328498255_25 e = .exercised ∨
      review check_eed328498255_25 e = .prohibited ↔ occurred check_eed328498255_25 e :=
  event_iff check_eed328498255_25 e
example : tests check_eed328498255_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第十六条（节选）　泸沽湖旅游观光项目应当符合泸沽湖所在区域的国土空间规划和相关专项规划，
正向行为及其限定核对
-/
def check_1c156a77d699_16 : Rule :=
  ⟨"泸沽湖旅游观光项目", .duty, none, "符合", "泸沽湖所在区域的国土空间规划和相关专项规划"⟩
theorem rule_1c156a77d699_16 (e : Evidence) :
    review check_1c156a77d699_16 e = .fulfilled ∨ review check_1c156a77d699_16 e = .exercised ∨
      review check_1c156a77d699_16 e = .prohibited ↔ occurred check_1c156a77d699_16 e :=
  event_iff check_1c156a77d699_16 e
example : tests check_1c156a77d699_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第十五条（节选）　价格鉴证机构对价格鉴证的文物、邮票、字画、贵重金银饰品、珠宝及其制品等特殊财物，应当委托有关法定机构作技术、质量鉴定，
正向行为及其限定核对
-/
def check_c5d6f5f885ee_15 : Rule :=
  ⟨"价格鉴证机构对价格鉴证的文物、邮票、字画、贵重金银饰品、珠宝及其制品等特殊财物，", .duty, none, "委托", "有关法定机构作技术、质量鉴定"⟩
theorem rule_c5d6f5f885ee_15 (e : Evidence) :
    review check_c5d6f5f885ee_15 e = .fulfilled ∨ review check_c5d6f5f885ee_15 e = .exercised ∨
      review check_c5d6f5f885ee_15 e = .prohibited ↔ occurred check_c5d6f5f885ee_15 e :=
  event_iff check_c5d6f5f885ee_15 e
example : tests check_c5d6f5f885ee_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第十六条（节选）　禁止销售走私烟草制品、出口回流国产烟、未缴付关税而流出免税店和保税区的烟草制品，
禁止行为与对象同案核对
-/
def check_faf0861f09f6_16 : Rule :=
  ⟨"", .ban, none, "销售", "走私烟草制品、出口回流国产烟、未缴付关税而流出免税店和保税区的烟草制品"⟩
theorem rule_faf0861f09f6_16 (e : Evidence) :
    review check_faf0861f09f6_16 e = .fulfilled ∨ review check_faf0861f09f6_16 e = .exercised ∨
      review check_faf0861f09f6_16 e = .prohibited ↔ occurred check_faf0861f09f6_16 e :=
  event_iff check_faf0861f09f6_16 e
example : tests check_faf0861f09f6_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十条（节选）　从事燃气燃烧器具安装、维修的企业应当取得符合国家相关规定的资质证书并在资质许可的范围内从事相关业务；
正向行为及其限定核对
-/
def check_ce5c5d4d2554_40 : Rule :=
  ⟨"从事燃气燃烧器具安装、维修的企业", .duty, none, "取得", "符合国家相关规定的资质证书并在资质许可的范围内从事相关业务"⟩
theorem rule_ce5c5d4d2554_40 (e : Evidence) :
    review check_ce5c5d4d2554_40 e = .fulfilled ∨ review check_ce5c5d4d2554_40 e = .exercised ∨
      review check_ce5c5d4d2554_40 e = .prohibited ↔ occurred check_ce5c5d4d2554_40 e :=
  event_iff check_ce5c5d4d2554_40 e
example : tests check_ce5c5d4d2554_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第二十二条（节选）　现代农业园区内经营主体应当依法执行安全生产国家标准或者行业标准，
正向行为及其限定核对
-/
def check_2bb447e90871_22 : Rule :=
  ⟨"现代农业园区内经营主体", .duty, (some "依法"), "执行", "安全生产国家标准或者行业标准"⟩
theorem rule_2bb447e90871_22 (e : Evidence) :
    review check_2bb447e90871_22 e = .fulfilled ∨ review check_2bb447e90871_22 e = .exercised ∨
      review check_2bb447e90871_22 e = .prohibited ↔ occurred check_2bb447e90871_22 e :=
  event_iff check_2bb447e90871_22 e
example : tests check_2bb447e90871_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二十二条（节选）　电信业务经营者应当加强对电信设施的保护，
正向行为及其限定核对
-/
def check_6a83c535926b_22 : Rule :=
  ⟨"电信业务经营者", .duty, none, "加强", "对电信设施的保护"⟩
theorem rule_6a83c535926b_22 (e : Evidence) :
    review check_6a83c535926b_22 e = .fulfilled ∨ review check_6a83c535926b_22 e = .exercised ∨
      review check_6a83c535926b_22 e = .prohibited ↔ occurred check_6a83c535926b_22 e :=
  event_iff check_6a83c535926b_22 e
example : tests check_6a83c535926b_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第十三条（节选）　设置安全警示标志应当符合城乡环境综合治理的有关要求。
正向行为及其限定核对
-/
def check_3d0f2a230e2c_13 : Rule :=
  ⟨"设置安全警示标志", .duty, none, "符合", "城乡环境综合治理的有关要求"⟩
theorem rule_3d0f2a230e2c_13 (e : Evidence) :
    review check_3d0f2a230e2c_13 e = .fulfilled ∨ review check_3d0f2a230e2c_13 e = .exercised ∨
      review check_3d0f2a230e2c_13 e = .prohibited ↔ occurred check_3d0f2a230e2c_13 e :=
  event_iff check_3d0f2a230e2c_13 e
example : tests check_3d0f2a230e2c_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第二十六条（节选）　供电人应当采用先进技术和科学管理措施降低电能损耗，
正向行为及其限定核对
-/
def check_3d0f2a230e2c_26 : Rule :=
  ⟨"供电人", .duty, none, "采用", "先进技术和科学管理措施降低电能损耗"⟩
theorem rule_3d0f2a230e2c_26 (e : Evidence) :
    review check_3d0f2a230e2c_26 e = .fulfilled ∨ review check_3d0f2a230e2c_26 e = .exercised ∨
      review check_3d0f2a230e2c_26 e = .prohibited ↔ occurred check_3d0f2a230e2c_26 e :=
  event_iff check_3d0f2a230e2c_26 e
example : tests check_3d0f2a230e2c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十七条（节选）　赡养人应当保障老年人精神文化方面的合理需求，
正向行为及其限定核对
-/
def check_8a406e4094cf_17 : Rule :=
  ⟨"赡养人", .duty, none, "保障", "老年人精神文化方面的合理需求"⟩
theorem rule_8a406e4094cf_17 (e : Evidence) :
    review check_8a406e4094cf_17 e = .fulfilled ∨ review check_8a406e4094cf_17 e = .exercised ∨
      review check_8a406e4094cf_17 e = .prohibited ↔ occurred check_8a406e4094cf_17 e :=
  event_iff check_8a406e4094cf_17 e
example : tests check_8a406e4094cf_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第十八条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚及婚后生活，
禁止行为与对象同案核对
-/
def check_8a406e4094cf_18 : Rule :=
  ⟨"子女或者其他亲属", .ban, none, "干涉", "老年人离婚、再婚及婚后生活"⟩
theorem rule_8a406e4094cf_18 (e : Evidence) :
    review check_8a406e4094cf_18 e = .fulfilled ∨ review check_8a406e4094cf_18 e = .exercised ∨
      review check_8a406e4094cf_18 e = .prohibited ↔ occurred check_8a406e4094cf_18 e :=
  event_iff check_8a406e4094cf_18 e
example : tests check_8a406e4094cf_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第十九条（节选）　计量检定机构在计量考核有效期内，质量检验机构和计量公正服务机构以及其它依法设置的为社会提供公证数据的检验机构在计量考核、认证有效期内，必须符合考核、认证条件，
正向行为及其限定核对
-/
def check_1cb93e0d50bb_19 : Rule :=
  ⟨"计量检定机构在计量考核有效期内，质量检验机构和计量公正服务机构以及其它依法设置的为社会提供公证数据的检验机构在计量考核、认证有效期内，", .duty, none, "符合", "考核、认证条件"⟩
theorem rule_1cb93e0d50bb_19 (e : Evidence) :
    review check_1cb93e0d50bb_19 e = .fulfilled ∨ review check_1cb93e0d50bb_19 e = .exercised ∨
      review check_1cb93e0d50bb_19 e = .prohibited ↔ occurred check_1cb93e0d50bb_19 e :=
  event_iff check_1cb93e0d50bb_19 e
example : tests check_1cb93e0d50bb_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十七条（节选）　财会监督可以采取日常监督、专项监督等方式。
可选行为及其限定核对
-/
def check_5fe52c96f18d_17 : Rule :=
  ⟨"财会监督", .option, none, "采取", "日常监督、专项监督等方式"⟩
theorem rule_5fe52c96f18d_17 (e : Evidence) :
    review check_5fe52c96f18d_17 e = .fulfilled ∨ review check_5fe52c96f18d_17 e = .exercised ∨
      review check_5fe52c96f18d_17 e = .prohibited ↔ occurred check_5fe52c96f18d_17 e :=
  event_iff check_5fe52c96f18d_17 e
example : tests check_5fe52c96f18d_17 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第三十八条（节选）　在赤水河流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价，
正向行为及其限定核对
-/
def check_f328f43bb027_38 : Rule :=
  ⟨"在赤水河流域内新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，", .duty, (some "依法"), "进行", "生态环境影响评价"⟩
theorem rule_f328f43bb027_38 (e : Evidence) :
    review check_f328f43bb027_38 e = .fulfilled ∨ review check_f328f43bb027_38 e = .exercised ∨
      review check_f328f43bb027_38 e = .prohibited ↔ occurred check_f328f43bb027_38 e :=
  event_iff check_f328f43bb027_38 e
example : tests check_f328f43bb027_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第二十七条（节选）　客货运输经营者应当使用符合国家规定标准的车辆，
正向行为及其限定核对
-/
def check_64d4165d6897_27 : Rule :=
  ⟨"客货运输经营者", .duty, none, "使用", "符合国家规定标准的车辆"⟩
theorem rule_64d4165d6897_27 (e : Evidence) :
    review check_64d4165d6897_27 e = .fulfilled ∨ review check_64d4165d6897_27 e = .exercised ∨
      review check_64d4165d6897_27 e = .prohibited ↔ occurred check_64d4165d6897_27 e :=
  event_iff check_64d4165d6897_27 e
example : tests check_64d4165d6897_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第四十七条（节选）　道路运输站（场）、机动车维修、机动车驾驶培训经营者应当负责从业人员的教育培训和安全管理工作。
正向行为及其限定核对
-/
def check_64d4165d6897_47 : Rule :=
  ⟨"道路运输站（场）、机动车维修、机动车驾驶培训经营者", .duty, none, "负责", "从业人员的教育培训和安全管理工作"⟩
theorem rule_64d4165d6897_47 (e : Evidence) :
    review check_64d4165d6897_47 e = .fulfilled ∨ review check_64d4165d6897_47 e = .exercised ∨
      review check_64d4165d6897_47 e = .prohibited ↔ occurred check_64d4165d6897_47 e :=
  event_iff check_64d4165d6897_47 e
example : tests check_64d4165d6897_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第十四条（节选）　酒类生产加工小作坊生产加工白酒应当使用纯粮固态法酿造，
正向行为及其限定核对
-/
def check_c970b2b2d406_14 : Rule :=
  ⟨"酒类生产加工小作坊生产加工白酒", .duty, none, "使用", "纯粮固态法酿造"⟩
theorem rule_c970b2b2d406_14 (e : Evidence) :
    review check_c970b2b2d406_14 e = .fulfilled ∨ review check_c970b2b2d406_14 e = .exercised ∨
      review check_c970b2b2d406_14 e = .prohibited ↔ occurred check_c970b2b2d406_14 e :=
  event_iff check_c970b2b2d406_14 e
example : tests check_c970b2b2d406_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第七条（节选）　铁路运输企业、铁路建设单位、铁路设备制造维修单位应当加强安全管理，
正向行为及其限定核对
-/
def check_48c372b2187b_7 : Rule :=
  ⟨"铁路运输企业、铁路建设单位、铁路设备制造维修单位", .duty, none, "加强", "安全管理"⟩
theorem rule_48c372b2187b_7 (e : Evidence) :
    review check_48c372b2187b_7 e = .fulfilled ∨ review check_48c372b2187b_7 e = .exercised ∨
      review check_48c372b2187b_7 e = .prohibited ↔ occurred check_48c372b2187b_7 e :=
  event_iff check_48c372b2187b_7 e
example : tests check_48c372b2187b_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十三条（节选）　进行非物质文化遗产调查应当征得调查对象同意，
正向行为及其限定核对
-/
def check_250e377c926c_13 : Rule :=
  ⟨"进行非物质文化遗产调查", .duty, none, "征得", "调查对象同意"⟩
theorem rule_250e377c926c_13 (e : Evidence) :
    review check_250e377c926c_13 e = .fulfilled ∨ review check_250e377c926c_13 e = .exercised ∨
      review check_250e377c926c_13 e = .prohibited ↔ occurred check_250e377c926c_13 e :=
  event_iff check_250e377c926c_13 e
example : tests check_250e377c926c_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三十三条（节选）　非税收入的收入情况应当纳入各级人民政府预算、决算报告，
正向行为及其限定核对
-/
def check_9285a0a8458d_33 : Rule :=
  ⟨"非税收入的收入情况", .duty, none, "纳入", "各级人民政府预算、决算报告"⟩
theorem rule_9285a0a8458d_33 (e : Evidence) :
    review check_9285a0a8458d_33 e = .fulfilled ∨ review check_9285a0a8458d_33 e = .exercised ∨
      review check_9285a0a8458d_33 e = .prohibited ↔ occurred check_9285a0a8458d_33 e :=
  event_iff check_9285a0a8458d_33 e
example : tests check_9285a0a8458d_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第二条（节选）　对任何犬只都必须进行登记、免疫、检测。
正向行为及其限定核对
-/
def check_875c5f4972a4_2 : Rule :=
  ⟨"对任何犬只都", .duty, none, "进行", "登记、免疫、检测"⟩
theorem rule_875c5f4972a4_2 (e : Evidence) :
    review check_875c5f4972a4_2 e = .fulfilled ∨ review check_875c5f4972a4_2 e = .exercised ∨
      review check_875c5f4972a4_2 e = .prohibited ↔ occurred check_875c5f4972a4_2 e :=
  event_iff check_875c5f4972a4_2 e
example : tests check_875c5f4972a4_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十一条（节选）　风景名胜区内的居民、游览者和其他人员，应当保护风景名胜资源，
正向行为及其限定核对
-/
def check_176ca4b79cef_31 : Rule :=
  ⟨"风景名胜区内的居民、游览者和其他人员，", .duty, none, "保护", "风景名胜资源"⟩
theorem rule_176ca4b79cef_31 (e : Evidence) :
    review check_176ca4b79cef_31 e = .fulfilled ∨ review check_176ca4b79cef_31 e = .exercised ∨
      review check_176ca4b79cef_31 e = .prohibited ↔ occurred check_176ca4b79cef_31 e :=
  event_iff check_176ca4b79cef_31 e
example : tests check_176ca4b79cef_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第四十三条（节选）　行人、非机动车、摩托车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车，以及其他设计最高时速低于七十公里的车辆，禁止进入高速公路。
禁止行为与对象同案核对
-/
def check_e5669cdbddaf_43 : Rule :=
  ⟨"行人、非机动车、摩托车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车，以及其他设计最高时速低于七十公里的车辆，", .ban, none, "进入", "高速公路"⟩
theorem rule_e5669cdbddaf_43 (e : Evidence) :
    review check_e5669cdbddaf_43 e = .fulfilled ∨ review check_e5669cdbddaf_43 e = .exercised ∨
      review check_e5669cdbddaf_43 e = .prohibited ↔ occurred check_e5669cdbddaf_43 e :=
  event_iff check_e5669cdbddaf_43 e
example : tests check_e5669cdbddaf_43 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十二条（节选）　三江新区应当建设四川南向开放桥头堡，
正向行为及其限定核对
-/
def check_0f9fd624a703_32 : Rule :=
  ⟨"三江新区", .duty, none, "建设", "四川南向开放桥头堡"⟩
theorem rule_0f9fd624a703_32 (e : Evidence) :
    review check_0f9fd624a703_32 e = .fulfilled ∨ review check_0f9fd624a703_32 e = .exercised ∨
      review check_0f9fd624a703_32 e = .prohibited ↔ occurred check_0f9fd624a703_32 e :=
  event_iff check_0f9fd624a703_32 e
example : tests check_0f9fd624a703_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十六条（节选）　三江新区应当发展绿色建筑，
正向行为及其限定核对
-/
def check_0f9fd624a703_36 : Rule :=
  ⟨"三江新区", .duty, none, "发展", "绿色建筑"⟩
theorem rule_0f9fd624a703_36 (e : Evidence) :
    review check_0f9fd624a703_36 e = .fulfilled ∨ review check_0f9fd624a703_36 e = .exercised ∨
      review check_0f9fd624a703_36 e = .prohibited ↔ occurred check_0f9fd624a703_36 e :=
  event_iff check_0f9fd624a703_36 e
example : tests check_0f9fd624a703_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第六条（节选）　东部新区应当承担起重大改革创新试点示范责任，
正向行为及其限定核对
-/
def check_422eb1c415b2_6 : Rule :=
  ⟨"东部新区", .duty, none, "承担", "起重大改革创新试点示范责任"⟩
theorem rule_422eb1c415b2_6 (e : Evidence) :
    review check_422eb1c415b2_6 e = .fulfilled ∨ review check_422eb1c415b2_6 e = .exercised ∨
      review check_422eb1c415b2_6 e = .prohibited ↔ occurred check_422eb1c415b2_6 e :=
  event_iff check_422eb1c415b2_6 e
example : tests check_422eb1c415b2_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十二条（节选）　东部新区管委会应当优化机构编制资源配置，
正向行为及其限定核对
-/
def check_422eb1c415b2_12 : Rule :=
  ⟨"东部新区管委会", .duty, none, "优化", "机构编制资源配置"⟩
theorem rule_422eb1c415b2_12 (e : Evidence) :
    review check_422eb1c415b2_12 e = .fulfilled ∨ review check_422eb1c415b2_12 e = .exercised ∨
      review check_422eb1c415b2_12 e = .prohibited ↔ occurred check_422eb1c415b2_12 e :=
  event_iff check_422eb1c415b2_12 e
example : tests check_422eb1c415b2_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十七条（节选）　东部新区应当发展绿色建筑，
正向行为及其限定核对
-/
def check_422eb1c415b2_47 : Rule :=
  ⟨"东部新区", .duty, none, "发展", "绿色建筑"⟩
theorem rule_422eb1c415b2_47 (e : Evidence) :
    review check_422eb1c415b2_47 e = .fulfilled ∨ review check_422eb1c415b2_47 e = .exercised ∨
      review check_422eb1c415b2_47 e = .prohibited ↔ occurred check_422eb1c415b2_47 e :=
  event_iff check_422eb1c415b2_47 e
example : tests check_422eb1c415b2_47 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第九条（节选）　示范区的规划与建设应当优化创新布局，
正向行为及其限定核对
-/
def check_98d30541d00d_9 : Rule :=
  ⟨"示范区的规划与建设", .duty, none, "优化", "创新布局"⟩
theorem rule_98d30541d00d_9 (e : Evidence) :
    review check_98d30541d00d_9 e = .fulfilled ∨ review check_98d30541d00d_9 e = .exercised ∨
      review check_98d30541d00d_9 e = .prohibited ↔ occurred check_98d30541d00d_9 e :=
  event_iff check_98d30541d00d_9 e
example : tests check_98d30541d00d_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
