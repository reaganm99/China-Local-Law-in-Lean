import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第十九条（节选）　禁止破坏生态环境和有碍可持续发展的项目进入开发区。
直接禁止行为
-/
def check_da0d7566ae59_19 : Rule := ⟨.direct, "", "", "破坏生态环境和有碍可持续发展的项目进入开发区"⟩
theorem rule_da0d7566ae59_19 (e : Evidence) :
    review check_da0d7566ae59_19 e = .conflict ↔ conflictFacts check_da0d7566ae59_19 e :=
  conflict_iff check_da0d7566ae59_19 e
example : tests check_da0d7566ae59_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十五条（节选）　以划拨方式取得土地使用权的中小学校、幼儿园的教育教学用地，不得出租、转让。
直接禁止行为
-/
def check_b0480dd66ff8_25 : Rule := ⟨.direct, "以划拨方式取得土地使用权的中小学校、幼儿园的教育教学用地，", "", "出租、转让"⟩
theorem rule_b0480dd66ff8_25 (e : Evidence) :
    review check_b0480dd66ff8_25 e = .conflict ↔ conflictFacts check_b0480dd66ff8_25 e :=
  conflict_iff check_b0480dd66ff8_25 e
example : tests check_b0480dd66ff8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第二十六条（节选）　不得在中小学校、幼儿园围墙外倚建各种建筑物、构筑物及其他设施。
直接禁止行为
-/
def check_b0480dd66ff8_26 : Rule := ⟨.direct, "", "", "在中小学校、幼儿园围墙外倚建各种建筑物、构筑物及其他设施"⟩
theorem rule_b0480dd66ff8_26 (e : Evidence) :
    review check_b0480dd66ff8_26 e = .conflict ↔ conflictFacts check_b0480dd66ff8_26 e :=
  conflict_iff check_b0480dd66ff8_26 e
example : tests check_b0480dd66ff8_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十一条（节选）　公园内不得建设与公园功能无关的建（构）筑物和其他设施。
直接禁止行为
-/
def check_53f630ee850d_21 : Rule := ⟨.direct, "公园内", "", "建设与公园功能无关的建（构）筑物和其他设施"⟩
theorem rule_53f630ee850d_21 (e : Evidence) :
    review check_53f630ee850d_21 e = .conflict ↔ conflictFacts check_53f630ee850d_21 e :=
  conflict_iff check_53f630ee850d_21 e
example : tests check_53f630ee850d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第二十三条（节选）　公园地下空间的开发利用不得影响植物正常生长和公园游园功能正常发挥。
直接禁止行为
-/
def check_53f630ee850d_23 : Rule := ⟨.direct, "公园地下空间的开发利用", "", "影响植物正常生长和公园游园功能正常发挥"⟩
theorem rule_53f630ee850d_23 (e : Evidence) :
    review check_53f630ee850d_23 e = .conflict ↔ conflictFacts check_53f630ee850d_23 e :=
  conflict_iff check_53f630ee850d_23 e
example : tests check_53f630ee850d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十七条（节选）　禁止采伐公益林林木。
直接禁止行为
-/
def check_849f0217b32c_17 : Rule := ⟨.direct, "", "", "采伐公益林林木"⟩
theorem rule_849f0217b32c_17 (e : Evidence) :
    review check_849f0217b32c_17 e = .conflict ↔ conflictFacts check_849f0217b32c_17 e :=
  conflict_iff check_849f0217b32c_17 e
example : tests check_849f0217b32c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第十九条（节选）　禁止采挖公益林区内的古树名木、珍贵树种向林区外移植和销售。
直接禁止行为
-/
def check_849f0217b32c_19 : Rule := ⟨.direct, "", "", "采挖公益林区内的古树名木、珍贵树种向林区外移植和销售"⟩
theorem rule_849f0217b32c_19 (e : Evidence) :
    review check_849f0217b32c_19 e = .conflict ↔ conflictFacts check_849f0217b32c_19 e :=
  conflict_iff check_849f0217b32c_19 e
example : tests check_849f0217b32c_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf06d09b352b
原文节选
第八条（节选）　重点管理区内禁止繁殖、经营、饲养危险犬只。
直接禁止行为
-/
def check_858182c09009_8 : Rule := ⟨.direct, "重点管理区内", "", "繁殖、经营、饲养危险犬只"⟩
theorem rule_858182c09009_8 (e : Evidence) :
    review check_858182c09009_8 e = .conflict ↔ conflictFacts check_858182c09009_8 e :=
  conflict_iff check_858182c09009_8 e
example : tests check_858182c09009_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b28f478d1f3b
原文节选
第八条（节选）　在城市公共供水管网覆盖范围内，任何单位和个人不得新建自建设施供水；
直接禁止行为
-/
def check_517714ca337b_8 : Rule := ⟨.direct, "在城市公共供水管网覆盖范围内，任何单位和个人", "", "新建自建设施供水"⟩
theorem rule_517714ca337b_8 (e : Evidence) :
    review check_517714ca337b_8 e = .conflict ↔ conflictFacts check_517714ca337b_8 e :=
  conflict_iff check_517714ca337b_8 e
example : tests check_517714ca337b_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第十四条（节选）　禁止在自然保护区内规划布点新的村庄。
直接禁止行为
-/
def check_594d0714b7a3_14 : Rule := ⟨.direct, "", "", "在自然保护区内规划布点新的村庄"⟩
theorem rule_594d0714b7a3_14 (e : Evidence) :
    review check_594d0714b7a3_14 e = .conflict ↔ conflictFacts check_594d0714b7a3_14 e :=
  conflict_iff check_594d0714b7a3_14 e
example : tests check_594d0714b7a3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第二十八条（节选）　在大明山内开展科研、考察、旅游、体育或者影视剧、广告拍摄等活动，不得破坏自然资源和生态环境。
直接禁止行为
-/
def check_594d0714b7a3_28 : Rule := ⟨.direct, "在大明山内开展科研、考察、旅游、体育或者影视剧、广告拍摄等活动，", "", "破坏自然资源和生态环境"⟩
theorem rule_594d0714b7a3_28 (e : Evidence) :
    review check_594d0714b7a3_28 e = .conflict ↔ conflictFacts check_594d0714b7a3_28 e :=
  conflict_iff check_594d0714b7a3_28 e
example : tests check_594d0714b7a3_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三十三条（节选）　自然保护区、自然保护小区和旅游景区（点）内禁止设置高杆广告。
直接禁止行为
-/
def check_594d0714b7a3_33 : Rule := ⟨.direct, "自然保护区、自然保护小区和旅游景区（点）内", "", "设置高杆广告"⟩
theorem rule_594d0714b7a3_33 (e : Evidence) :
    review check_594d0714b7a3_33 e = .conflict ↔ conflictFacts check_594d0714b7a3_33 e :=
  conflict_iff check_594d0714b7a3_33 e
example : tests check_594d0714b7a3_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第二十三条（节选）　禁止在二十五度以上的坡地开垦种植农作物。
直接禁止行为
-/
def check_73f5c7c48a90_23 : Rule := ⟨.direct, "", "", "在二十五度以上的坡地开垦种植农作物"⟩
theorem rule_73f5c7c48a90_23 (e : Evidence) :
    review check_73f5c7c48a90_23 e = .conflict ↔ conflictFacts check_73f5c7c48a90_23 e :=
  conflict_iff check_73f5c7c48a90_23 e
example : tests check_73f5c7c48a90_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第二十五条（节选）　禁止使用网袋、迷魂阵、地笼、大缯、拖网等破坏渔业资源的捕捞方法或者禁用的渔具进行捕捞。
直接禁止行为
-/
def check_73f5c7c48a90_25 : Rule := ⟨.direct, "", "", "使用网袋、迷魂阵、地笼、大缯、拖网等破坏渔业资源的捕捞方法或者禁用的渔具进行捕捞"⟩
theorem rule_73f5c7c48a90_25 (e : Evidence) :
    review check_73f5c7c48a90_25 e = .conflict ↔ conflictFacts check_73f5c7c48a90_25 e :=
  conflict_iff check_73f5c7c48a90_25 e
example : tests check_73f5c7c48a90_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第二十六条（节选）　未经管理机构同意，禁止在湿地公园内放生动物。
须事先取得同意
-/
def check_73f5c7c48a90_26 : Rule := ⟨.prior .consent, "未经管理机构同意，", "未经管理机构同意", "在湿地公园内放生动物"⟩
theorem rule_73f5c7c48a90_26 (e : Evidence) :
    review check_73f5c7c48a90_26 e = .conflict ↔ conflictFacts check_73f5c7c48a90_26 e :=
  conflict_iff check_73f5c7c48a90_26 e
example : tests check_73f5c7c48a90_26 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第二十三条（节选）　昆仑关和保护控制区内禁止设立采矿权、商业性探矿权。
直接禁止行为
-/
def check_7ffb79c0b015_23 : Rule := ⟨.direct, "昆仑关和保护控制区内", "", "设立采矿权、商业性探矿权"⟩
theorem rule_7ffb79c0b015_23 (e : Evidence) :
    review check_7ffb79c0b015_23 e = .conflict ↔ conflictFacts check_7ffb79c0b015_23 e :=
  conflict_iff check_7ffb79c0b015_23 e
example : tests check_7ffb79c0b015_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第十八条（节选）　经检测超过国家排放标准或者排放黑烟等可见污染物的非道路移动机械不得继续使用。
直接禁止行为
-/
def check_3e0acf13b01c_18 : Rule := ⟨.direct, "经检测超过国家排放标准或者排放黑烟等可见污染物的非道路移动机械", "", "继续使用"⟩
theorem rule_3e0acf13b01c_18 (e : Evidence) :
    review check_3e0acf13b01c_18 e = .conflict ↔ conflictFacts check_3e0acf13b01c_18 e :=
  conflict_iff check_3e0acf13b01c_18 e
example : tests check_3e0acf13b01c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十八条（节选）　禁止乱埋乱葬。
直接禁止行为
-/
def check_cb2c1575f409_18 : Rule := ⟨.direct, "", "", "乱埋乱葬"⟩
theorem rule_cb2c1575f409_18 (e : Evidence) :
    review check_cb2c1575f409_18 e = .conflict ↔ conflictFacts check_cb2c1575f409_18 e :=
  conflict_iff check_cb2c1575f409_18 e
example : tests check_cb2c1575f409_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第十九条（节选）　禁止生产、经营封建迷信用品。
直接禁止行为
-/
def check_cb2c1575f409_19 : Rule := ⟨.direct, "", "", "生产、经营封建迷信用品"⟩
theorem rule_cb2c1575f409_19 (e : Evidence) :
    review check_cb2c1575f409_19 e = .conflict ↔ conflictFacts check_cb2c1575f409_19 e :=
  conflict_iff check_cb2c1575f409_19 e
example : tests check_cb2c1575f409_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第二十一条（节选）　禁止建立和恢复宗族墓地。
直接禁止行为
-/
def check_cb2c1575f409_21 : Rule := ⟨.direct, "", "", "建立和恢复宗族墓地"⟩
theorem rule_cb2c1575f409_21 (e : Evidence) :
    review check_cb2c1575f409_21 e = .conflict ↔ conflictFacts check_cb2c1575f409_21 e :=
  conflict_iff check_cb2c1575f409_21 e
example : tests check_cb2c1575f409_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二十五条（节选）　水库开发利用不得缩小汇水面积。
直接禁止行为
-/
def check_1577178cee66_25 : Rule := ⟨.direct, "水库开发利用", "", "缩小汇水面积"⟩
theorem rule_1577178cee66_25 (e : Evidence) :
    review check_1577178cee66_25 e = .conflict ↔ conflictFacts check_1577178cee66_25 e :=
  conflict_iff check_1577178cee66_25 e
example : tests check_1577178cee66_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二十六条（节选）　在水库汇水区域内，禁止建设化学制浆造纸、制革、酿造、染料、印染、电镀以及其他排放含磷、氮等污染物的项目。
直接禁止行为
-/
def check_1577178cee66_26 : Rule := ⟨.direct, "在水库汇水区域内，", "", "建设化学制浆造纸、制革、酿造、染料、印染、电镀以及其他排放含磷、氮等污染物的项目"⟩
theorem rule_1577178cee66_26 (e : Evidence) :
    review check_1577178cee66_26 e = .conflict ↔ conflictFacts check_1577178cee66_26 e :=
  conflict_iff check_1577178cee66_26 e
example : tests check_1577178cee66_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第十二条（节选）　禁止在高层建筑周边和扑救场地上空设置妨碍消防车作业的障碍物。
直接禁止行为
-/
def check_4ce3e9d15f02_12 : Rule := ⟨.direct, "", "", "在高层建筑周边和扑救场地上空设置妨碍消防车作业的障碍物"⟩
theorem rule_4ce3e9d15f02_12 (e : Evidence) :
    review check_4ce3e9d15f02_12 e = .conflict ↔ conflictFacts check_4ce3e9d15f02_12 e :=
  conflict_iff check_4ce3e9d15f02_12 e
example : tests check_4ce3e9d15f02_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第二十四条（节选）　禁止组织未成年人参加火灾扑救。
直接禁止行为
-/
def check_4ce3e9d15f02_24 : Rule := ⟨.direct, "", "", "组织未成年人参加火灾扑救"⟩
theorem rule_4ce3e9d15f02_24 (e : Evidence) :
    review check_4ce3e9d15f02_24 e = .conflict ↔ conflictFacts check_4ce3e9d15f02_24 e :=
  conflict_iff check_4ce3e9d15f02_24 e
example : tests check_4ce3e9d15f02_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第十一条（节选）　清真食品生产经营场所不得制作、销售具有清真饮食习惯的少数民族禁忌的食品。
直接禁止行为
-/
def check_5663b490f8fb_11 : Rule := ⟨.direct, "清真食品生产经营场所", "", "制作、销售具有清真饮食习惯的少数民族禁忌的食品"⟩
theorem rule_5663b490f8fb_11 (e : Evidence) :
    review check_5663b490f8fb_11 e = .conflict ↔ conflictFacts check_5663b490f8fb_11 e :=
  conflict_iff check_5663b490f8fb_11 e
example : tests check_5663b490f8fb_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第五条（节选）　在管道燃气已覆盖的区域内不得新建气化站、瓶组气化站等管道供气装置。
直接禁止行为
-/
def check_03e98c852a3e_5 : Rule := ⟨.direct, "在管道燃气已覆盖的区域内", "", "新建气化站、瓶组气化站等管道供气装置"⟩
theorem rule_03e98c852a3e_5 (e : Evidence) :
    review check_03e98c852a3e_5 e = .conflict ↔ conflictFacts check_03e98c852a3e_5 e :=
  conflict_iff check_03e98c852a3e_5 e
example : tests check_03e98c852a3e_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第十七条（节选）　在噪声敏感建筑物集中区域内，禁止从事机械切割、加工等严重干扰居民正常休息的工业生产活动。
直接禁止行为
-/
def check_19822b9404c3_17 : Rule := ⟨.direct, "在噪声敏感建筑物集中区域内，", "", "从事机械切割、加工等严重干扰居民正常休息的工业生产活动"⟩
theorem rule_19822b9404c3_17 (e : Evidence) :
    review check_19822b9404c3_17 e = .conflict ↔ conflictFacts check_19822b9404c3_17 e :=
  conflict_iff check_19822b9404c3_17 e
example : tests check_19822b9404c3_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十七条（节选）　在已竣工交付使用的居民住宅楼从事室内装修、制作家具、室外修缮等活动，禁止在午间、夜间施工；
直接禁止行为
-/
def check_19822b9404c3_27 : Rule := ⟨.direct, "在已竣工交付使用的居民住宅楼从事室内装修、制作家具、室外修缮等活动，", "", "在午间、夜间施工"⟩
theorem rule_19822b9404c3_27 (e : Evidence) :
    review check_19822b9404c3_27 e = .conflict ↔ conflictFacts check_19822b9404c3_27 e :=
  conflict_iff check_19822b9404c3_27 e
example : tests check_19822b9404c3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第三十条（节选）　在居住区、广场、公园等区域，午间、夜间不得进行产生环境噪声并影响周边居民正常休息的文体娱乐等活动。
直接禁止行为
-/
def check_19822b9404c3_30 : Rule := ⟨.direct, "在居住区、广场、公园等区域，午间、夜间", "", "进行产生环境噪声并影响周边居民正常休息的文体娱乐等活动"⟩
theorem rule_19822b9404c3_30 (e : Evidence) :
    review check_19822b9404c3_30 e = .conflict ↔ conflictFacts check_19822b9404c3_30 e :=
  conflict_iff check_19822b9404c3_30 e
example : tests check_19822b9404c3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第二十二条（节选）　禁止使用其他电动自行车的号牌、行驶证。
直接禁止行为
-/
def check_35a80e532b79_22 : Rule := ⟨.direct, "", "", "使用其他电动自行车的号牌、行驶证"⟩
theorem rule_35a80e532b79_22 (e : Evidence) :
    review check_35a80e532b79_22 e = .conflict ↔ conflictFacts check_35a80e532b79_22 e :=
  conflict_iff check_35a80e532b79_22 e
example : tests check_35a80e532b79_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第十四条（节选）　禁止在保护范围内二十五度以上的坡地开垦种植农作物。
直接禁止行为
-/
def check_c5f3aacb4d97_14 : Rule := ⟨.direct, "", "", "在保护范围内二十五度以上的坡地开垦种植农作物"⟩
theorem rule_c5f3aacb4d97_14 (e : Evidence) :
    review check_c5f3aacb4d97_14 e = .conflict ↔ conflictFacts check_c5f3aacb4d97_14 e :=
  conflict_iff check_c5f3aacb4d97_14 e
example : tests check_c5f3aacb4d97_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十二条（节选）　禁止在保护范围内新建工业项目。
直接禁止行为
-/
def check_c5f3aacb4d97_22 : Rule := ⟨.direct, "", "", "在保护范围内新建工业项目"⟩
theorem rule_c5f3aacb4d97_22 (e : Evidence) :
    review check_c5f3aacb4d97_22 e = .conflict ↔ conflictFacts check_c5f3aacb4d97_22 e :=
  conflict_iff check_c5f3aacb4d97_22 e
example : tests check_c5f3aacb4d97_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第十九条（节选）　在道路上驾驶机动车、非机动车不得实施互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全的行为。
直接禁止行为
-/
def check_c0ea741b3101_19 : Rule := ⟨.direct, "在道路上驾驶机动车、非机动车", "", "实施互相追逐、竞驶、竞技、驾驶表演等危害道路交通安全的行为"⟩
theorem rule_c0ea741b3101_19 (e : Evidence) :
    review check_c0ea741b3101_19 e = .conflict ↔ conflictFacts check_c0ea741b3101_19 e :=
  conflict_iff check_c0ea741b3101_19 e
example : tests check_c0ea741b3101_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第二十二条（节选）　禁止机动车穿插或者使用危险报警闪光灯尾随执行紧急任务的车队或者特种车辆。
直接禁止行为
-/
def check_c0ea741b3101_22 : Rule := ⟨.direct, "", "", "机动车穿插或者使用危险报警闪光灯尾随执行紧急任务的车队或者特种车辆"⟩
theorem rule_c0ea741b3101_22 (e : Evidence) :
    review check_c0ea741b3101_22 e = .conflict ↔ conflictFacts check_c0ea741b3101_22 e :=
  conflict_iff check_c0ea741b3101_22 e
example : tests check_c0ea741b3101_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第三十一条（节选）　电动自行车、残疾人机动轮椅车不得安装车伞、车篷。
直接禁止行为
-/
def check_c0ea741b3101_31 : Rule := ⟨.direct, "电动自行车、残疾人机动轮椅车", "", "安装车伞、车篷"⟩
theorem rule_c0ea741b3101_31 (e : Evidence) :
    review check_c0ea741b3101_31 e = .conflict ↔ conflictFacts check_c0ea741b3101_31 e :=
  conflict_iff check_c0ea741b3101_31 e
example : tests check_c0ea741b3101_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第三十三条（节选）　禁止利用电动自行车、残疾人机动轮椅车从事道路客运经营活动。
直接禁止行为
-/
def check_c0ea741b3101_33 : Rule := ⟨.direct, "", "", "利用电动自行车、残疾人机动轮椅车从事道路客运经营活动"⟩
theorem rule_c0ea741b3101_33 (e : Evidence) :
    review check_c0ea741b3101_33 e = .conflict ↔ conflictFacts check_c0ea741b3101_33 e :=
  conflict_iff check_c0ea741b3101_33 e
example : tests check_c0ea741b3101_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第二十一条（节选）　禁止在流域河流沿岸倾倒、堆放生活垃圾、建筑垃圾、医疗垃圾及其他废弃物。
直接禁止行为
-/
def check_04302eb74247_21 : Rule := ⟨.direct, "", "", "在流域河流沿岸倾倒、堆放生活垃圾、建筑垃圾、医疗垃圾及其他废弃物"⟩
theorem rule_04302eb74247_21 (e : Evidence) :
    review check_04302eb74247_21 e = .conflict ↔ conflictFacts check_04302eb74247_21 e :=
  conflict_iff check_04302eb74247_21 e
example : tests check_04302eb74247_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第十八条（节选）　隔离设施不得影响通航和排洪。
直接禁止行为
-/
def check_0c6ee43ad832_18 : Rule := ⟨.direct, "隔离设施", "", "影响通航和排洪"⟩
theorem rule_0c6ee43ad832_18 (e : Evidence) :
    review check_0c6ee43ad832_18 e = .conflict ↔ conflictFacts check_0c6ee43ad832_18 e :=
  conflict_iff check_0c6ee43ad832_18 e
example : tests check_0c6ee43ad832_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第十五条（节选）　在茉莉花种植基地内，禁止种植不利于茉莉花种植、生长的林木及其他农作物。
直接禁止行为
-/
def check_849bde8cc364_15 : Rule := ⟨.direct, "在茉莉花种植基地内，", "", "种植不利于茉莉花种植、生长的林木及其他农作物"⟩
theorem rule_849bde8cc364_15 (e : Evidence) :
    review check_849bde8cc364_15 e = .conflict ↔ conflictFacts check_849bde8cc364_15 e :=
  conflict_iff check_849bde8cc364_15 e
example : tests check_849bde8cc364_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
