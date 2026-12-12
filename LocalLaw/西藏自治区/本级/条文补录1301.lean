import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第九条（节选）　自治区人大常委会的组成人员不得担任地方国家行政机关、审判机关和检察机关的职务。
直接禁止行为
-/
def check_6075cdd2f89f_9 : Rule := ⟨.direct, "自治区人大常委会的组成人员", "", "担任地方国家行政机关、审判机关和检察机关的职务"⟩
theorem rule_6075cdd2f89f_9 (e : Evidence) :
    review check_6075cdd2f89f_9 e = .conflict ↔ conflictFacts check_6075cdd2f89f_9 e :=
  conflict_iff check_6075cdd2f89f_9 e
example : tests check_6075cdd2f89f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第五十条（节选）　在职国家机关工作人员，不得领取人民调解员补贴。
直接禁止行为
-/
def check_396b79cd5006_50 : Rule := ⟨.direct, "在职国家机关工作人员，", "", "领取人民调解员补贴"⟩
theorem rule_396b79cd5006_50 (e : Evidence) :
    review check_396b79cd5006_50 e = .conflict ↔ conflictFacts check_396b79cd5006_50 e :=
  conflict_iff check_396b79cd5006_50 e
example : tests check_396b79cd5006_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第二十二条（节选）　禁止围标、串标、陪标、私下定标；
直接禁止行为
-/
def check_dcc6233eef38_22 : Rule := ⟨.direct, "", "", "围标、串标、陪标、私下定标"⟩
theorem rule_dcc6233eef38_22 (e : Evidence) :
    review check_dcc6233eef38_22 e = .conflict ↔ conflictFacts check_dcc6233eef38_22 e :=
  conflict_iff check_dcc6233eef38_22 e
example : tests check_dcc6233eef38_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四十四条（节选）　任何单位不得以任何方式强制中小企业赞助捐赠、订购书籍报刊和音像制品、加入社团、购买指定产品或者接受指定服务。
直接禁止行为
-/
def check_f0133d5db50e_44 : Rule := ⟨.direct, "任何单位", "", "以任何方式强制中小企业赞助捐赠、订购书籍报刊和音像制品、加入社团、购买指定产品或者接受指定服务"⟩
theorem rule_f0133d5db50e_44 (e : Evidence) :
    review check_f0133d5db50e_44 e = .conflict ↔ conflictFacts check_f0133d5db50e_44 e :=
  conflict_iff check_f0133d5db50e_44 e
example : tests check_f0133d5db50e_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十条（节选）　公安机关各警种、部门和基层所队不得自行组织招聘辅警。
直接禁止行为
-/
def check_07d966e92372_10 : Rule := ⟨.direct, "公安机关各警种、部门和基层所队", "", "自行组织招聘辅警"⟩
theorem rule_07d966e92372_10 (e : Evidence) :
    review check_07d966e92372_10 e = .conflict ↔ conflictFacts check_07d966e92372_10 e :=
  conflict_iff check_07d966e92372_10 e
example : tests check_07d966e92372_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十八条（节选）　公路建设项目的勘察、设计单位不得转包或违法分包所承揽的工程；
直接禁止行为
-/
def check_e82a8b2dd0b1_18 : Rule := ⟨.direct, "公路建设项目的勘察、设计单位", "", "转包或违法分包所承揽的工程"⟩
theorem rule_e82a8b2dd0b1_18 (e : Evidence) :
    review check_e82a8b2dd0b1_18 e = .conflict ↔ conflictFacts check_e82a8b2dd0b1_18 e :=
  conflict_iff check_e82a8b2dd0b1_18 e
example : tests check_e82a8b2dd0b1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第五十五条（节选）　不得伪造、涂改、转让和转借使用证。
直接禁止行为
-/
def check_e82a8b2dd0b1_55 : Rule := ⟨.direct, "", "", "伪造、涂改、转让和转借使用证"⟩
theorem rule_e82a8b2dd0b1_55 (e : Evidence) :
    review check_e82a8b2dd0b1_55 e = .conflict ↔ conflictFacts check_e82a8b2dd0b1_55 e :=
  conflict_iff check_e82a8b2dd0b1_55 e
example : tests check_e82a8b2dd0b1_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第十一条（节选）　严禁开设改变冰川原生状态的项目。
直接禁止行为
-/
def check_3f3efb4dc3c9_11 : Rule := ⟨.direct, "", "", "开设改变冰川原生状态的项目"⟩
theorem rule_3f3efb4dc3c9_11 (e : Evidence) :
    review check_3f3efb4dc3c9_11 e = .conflict ↔ conflictFacts check_3f3efb4dc3c9_11 e :=
  conflict_iff check_3f3efb4dc3c9_11 e
example : tests check_3f3efb4dc3c9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第五条（节选）　司法鉴定机构和司法鉴定人依法开展司法鉴定活动受法律保护，任何组织和个人不得非法干预。
直接禁止行为
-/
def check_81acc089d611_5 : Rule := ⟨.direct, "司法鉴定机构和司法鉴定人依法开展司法鉴定活动受法律保护，任何组织和个人", "", "非法干预"⟩
theorem rule_81acc089d611_5 (e : Evidence) :
    review check_81acc089d611_5 e = .conflict ↔ conflictFacts check_81acc089d611_5 e :=
  conflict_iff check_81acc089d611_5 e
example : tests check_81acc089d611_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第三十一条（节选）　推广适应高原气候的全生物可降解农用薄膜，禁止任何单位和个人随意弃置、掩埋或者焚烧农用薄膜。
直接禁止行为
-/
def check_8ec04bb8721f_31 : Rule := ⟨.direct, "推广适应高原气候的全生物可降解农用薄膜，", "", "任何单位和个人随意弃置、掩埋或者焚烧农用薄膜"⟩
theorem rule_8ec04bb8721f_31 (e : Evidence) :
    review check_8ec04bb8721f_31 e = .conflict ↔ conflictFacts check_8ec04bb8721f_31 e :=
  conflict_iff check_8ec04bb8721f_31 e
example : tests check_8ec04bb8721f_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十三条（节选）　禁止生产、进口或者销售大气污染物排放超过国家标准的机动车船、非道路移动机械及其发动机。
直接禁止行为
-/
def check_1c5e40ec8ca9_33 : Rule := ⟨.direct, "", "", "生产、进口或者销售大气污染物排放超过国家标准的机动车船、非道路移动机械及其发动机"⟩
theorem rule_1c5e40ec8ca9_33 (e : Evidence) :
    review check_1c5e40ec8ca9_33 e = .conflict ↔ conflictFacts check_1c5e40ec8ca9_33 e :=
  conflict_iff check_1c5e40ec8ca9_33 e
example : tests check_1c5e40ec8ca9_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十七条（节选）　机动车船、非道路移动机械所有人不得以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车船、非道路移动机械排放检验。
直接禁止行为
-/
def check_1c5e40ec8ca9_37 : Rule := ⟨.direct, "机动车船、非道路移动机械所有人", "", "以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车船、非道路移动机械排放检验"⟩
theorem rule_1c5e40ec8ca9_37 (e : Evidence) :
    review check_1c5e40ec8ca9_37 e = .conflict ↔ conflictFacts check_1c5e40ec8ca9_37 e :=
  conflict_iff check_1c5e40ec8ca9_37 e
example : tests check_1c5e40ec8ca9_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十九条（节选）　禁止生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂；
直接禁止行为
-/
def check_1c5e40ec8ca9_39 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合标准的机动车船、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_1c5e40ec8ca9_39 (e : Evidence) :
    review check_1c5e40ec8ca9_39 e = .conflict ↔ conflictFacts check_1c5e40ec8ca9_39 e :=
  conflict_iff check_1c5e40ec8ca9_39 e
example : tests check_1c5e40ec8ca9_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第四十四条（节选）　在划定的高污染燃料禁燃区内，禁止销售、燃用高污染燃料。
直接禁止行为
-/
def check_1c5e40ec8ca9_44 : Rule := ⟨.direct, "在划定的高污染燃料禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_1c5e40ec8ca9_44 (e : Evidence) :
    review check_1c5e40ec8ca9_44 e = .conflict ↔ conflictFacts check_1c5e40ec8ca9_44 e :=
  conflict_iff check_1c5e40ec8ca9_44 e
example : tests check_1c5e40ec8ca9_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十八条（节选）　生产经营单位不得使用纳入国家和自治区淘汰目录的工艺、设备。
直接禁止行为
-/
def check_c565314c7ae0_28 : Rule := ⟨.direct, "生产经营单位", "", "使用纳入国家和自治区淘汰目录的工艺、设备"⟩
theorem rule_c565314c7ae0_28 (e : Evidence) :
    review check_c565314c7ae0_28 e = .conflict ↔ conflictFacts check_c565314c7ae0_28 e :=
  conflict_iff check_c565314c7ae0_28 e
example : tests check_c565314c7ae0_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四十九条（节选）　在油气长输管道、高压输电线路、重大危险源等场所和设施的安全距离范围内，不得批准新建建筑物、构筑物。
直接禁止行为
-/
def check_c565314c7ae0_49 : Rule := ⟨.direct, "在油气长输管道、高压输电线路、重大危险源等场所和设施的安全距离范围内，", "", "批准新建建筑物、构筑物"⟩
theorem rule_c565314c7ae0_49 (e : Evidence) :
    review check_c565314c7ae0_49 e = .conflict ↔ conflictFacts check_c565314c7ae0_49 e :=
  conflict_iff check_c565314c7ae0_49 e
example : tests check_c565314c7ae0_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第八条（节选）　各宗教不得恢复或者变相恢复已经被废除的封建特权和宗教活动场所之间的隶属关系。
直接禁止行为
-/
def check_72b689561d53_8 : Rule := ⟨.direct, "各宗教", "", "恢复或者变相恢复已经被废除的封建特权和宗教活动场所之间的隶属关系"⟩
theorem rule_72b689561d53_8 (e : Evidence) :
    review check_72b689561d53_8 e = .conflict ↔ conflictFacts check_72b689561d53_8 e :=
  conflict_iff check_72b689561d53_8 e
example : tests check_72b689561d53_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第十五条（节选）　其他任何组织和个人不得设立宗教院校。
直接禁止行为
-/
def check_72b689561d53_15 : Rule := ⟨.direct, "其他任何组织和个人", "", "设立宗教院校"⟩
theorem rule_72b689561d53_15 (e : Evidence) :
    review check_72b689561d53_15 e = .conflict ↔ conflictFacts check_72b689561d53_15 e :=
  conflict_iff check_72b689561d53_15 e
example : tests check_72b689561d53_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十四条（节选）　禁止在宗教活动场所外修建大型露天宗教造像；
直接禁止行为
-/
def check_72b689561d53_24 : Rule := ⟨.direct, "", "", "在宗教活动场所外修建大型露天宗教造像"⟩
theorem rule_72b689561d53_24 (e : Evidence) :
    review check_72b689561d53_24 e = .conflict ↔ conflictFacts check_72b689561d53_24 e :=
  conflict_iff check_72b689561d53_24 e
example : tests check_72b689561d53_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十五条（节选）　禁止诱使、胁迫未成年人信仰宗教、参加宗教活动。
直接禁止行为
-/
def check_72b689561d53_35 : Rule := ⟨.direct, "", "", "诱使、胁迫未成年人信仰宗教、参加宗教活动"⟩
theorem rule_72b689561d53_35 (e : Evidence) :
    review check_72b689561d53_35 e = .conflict ↔ conflictFacts check_72b689561d53_35 e :=
  conflict_iff check_72b689561d53_35 e
example : tests check_72b689561d53_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三十八条（节选）　活佛亲属或者监护人不得干涉活佛所在宗教活动场所的事务。
直接禁止行为
-/
def check_72b689561d53_38 : Rule := ⟨.direct, "活佛亲属或者监护人", "", "干涉活佛所在宗教活动场所的事务"⟩
theorem rule_72b689561d53_38 (e : Evidence) :
    review check_72b689561d53_38 e = .conflict ↔ conflictFacts check_72b689561d53_38 e :=
  conflict_iff check_72b689561d53_38 e
example : tests check_72b689561d53_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十六条（节选）　不得接受境外组织和个人附带条件的捐赠。
直接禁止行为
-/
def check_72b689561d53_56 : Rule := ⟨.direct, "", "", "接受境外组织和个人附带条件的捐赠"⟩
theorem rule_72b689561d53_56 (e : Evidence) :
    review check_72b689561d53_56 e = .conflict ↔ conflictFacts check_72b689561d53_56 e :=
  conflict_iff check_72b689561d53_56 e
example : tests check_72b689561d53_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第六十七条（节选）　禁止在宗教院校以外的学校以及其他教育机构传播宗教、发展信徒、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_72b689561d53_67 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校以及其他教育机构传播宗教、发展信徒、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_72b689561d53_67 (e : Evidence) :
    review check_72b689561d53_67 e = .conflict ↔ conflictFacts check_72b689561d53_67 e :=
  conflict_iff check_72b689561d53_67 e
example : tests check_72b689561d53_67 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第十一条（节选）　学校招收适龄儿童、少年入学,不得采取任何测试、面试等方式变相考试。
直接禁止行为
-/
def check_b7c3d480147a_11 : Rule := ⟨.direct, "学校招收适龄儿童、少年入学,", "", "采取任何测试、面试等方式变相考试"⟩
theorem rule_b7c3d480147a_11 (e : Evidence) :
    review check_b7c3d480147a_11 e = .conflict ↔ conflictFacts check_b7c3d480147a_11 e :=
  conflict_iff check_b7c3d480147a_11 e
example : tests check_b7c3d480147a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第十八条（节选）　学校不得分设重点班和非重点班。
直接禁止行为
-/
def check_b7c3d480147a_18 : Rule := ⟨.direct, "学校", "", "分设重点班和非重点班"⟩
theorem rule_b7c3d480147a_18 (e : Evidence) :
    review check_b7c3d480147a_18 e = .conflict ↔ conflictFacts check_b7c3d480147a_18 e :=
  conflict_iff check_b7c3d480147a_18 e
example : tests check_b7c3d480147a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第二十七条（节选）　严禁向学生灌输宗教、迷信思想。
直接禁止行为
-/
def check_b7c3d480147a_27 : Rule := ⟨.direct, "", "", "向学生灌输宗教、迷信思想"⟩
theorem rule_b7c3d480147a_27 (e : Evidence) :
    review check_b7c3d480147a_27 e = .conflict ↔ conflictFacts check_b7c3d480147a_27 e :=
  conflict_iff check_b7c3d480147a_27 e
example : tests check_b7c3d480147a_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十八条（节选）　代表候选人及其近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_758e72528b0c_48 : Rule := ⟨.direct, "代表候选人及其近亲属", "", "担任监票人、计票人"⟩
theorem rule_758e72528b0c_48 (e : Evidence) :
    review check_758e72528b0c_48 e = .conflict ↔ conflictFacts check_758e72528b0c_48 e :=
  conflict_iff check_758e72528b0c_48 e
example : tests check_758e72528b0c_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第五条（节选）　未经登记，不得以农牧民专业合作社的名义从事经营活动。
须事先办理手续
-/
def check_d65b11640eb8_5 : Rule := ⟨.prior .procedure, "未经登记，", "未经登记", "以农牧民专业合作社的名义从事经营活动"⟩
theorem rule_d65b11640eb8_5 (e : Evidence) :
    review check_d65b11640eb8_5 e = .conflict ↔ conflictFacts check_d65b11640eb8_5 e :=
  conflict_iff check_d65b11640eb8_5 e
example : tests check_d65b11640eb8_5 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第九条（节选）　农牧民专业合作社成员不得以对本社或者其他成员的债权充抵出资；
直接禁止行为
-/
def check_d65b11640eb8_9 : Rule := ⟨.direct, "农牧民专业合作社成员", "", "以对本社或者其他成员的债权充抵出资"⟩
theorem rule_d65b11640eb8_9 (e : Evidence) :
    review check_d65b11640eb8_9 e = .conflict ↔ conflictFacts check_d65b11640eb8_9 e :=
  conflict_iff check_d65b11640eb8_9 e
example : tests check_d65b11640eb8_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第四十二条（节选）　农村村民一户只能拥有一处宅基地，不得超出批准的宅基地用地范围建造住宅。
直接禁止行为
-/
def check_b0e19c782bc7_42 : Rule := ⟨.direct, "农村村民一户只能拥有一处宅基地，", "", "超出批准的宅基地用地范围建造住宅"⟩
theorem rule_b0e19c782bc7_42 (e : Evidence) :
    review check_b0e19c782bc7_42 e = .conflict ↔ conflictFacts check_b0e19c782bc7_42 e :=
  conflict_iff check_b0e19c782bc7_42 e
example : tests check_b0e19c782bc7_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十条（节选）　不得因未婚、结婚、离婚、丧偶等为由剥夺女性农村集体经济组织成员的身份。
直接禁止行为
-/
def check_c06d4353a3e2_30 : Rule := ⟨.direct, "", "", "因未婚、结婚、离婚、丧偶等为由剥夺女性农村集体经济组织成员的身份"⟩
theorem rule_c06d4353a3e2_30 (e : Evidence) :
    review check_c06d4353a3e2_30 e = .conflict ↔ conflictFacts check_c06d4353a3e2_30 e :=
  conflict_iff check_c06d4353a3e2_30 e
example : tests check_c06d4353a3e2_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十五条（节选）　禁止利用与女性未成年人的教养关系对其实施性侵害。
直接禁止行为
-/
def check_c06d4353a3e2_35 : Rule := ⟨.direct, "", "", "利用与女性未成年人的教养关系对其实施性侵害"⟩
theorem rule_c06d4353a3e2_35 (e : Evidence) :
    review check_c06d4353a3e2_35 e = .conflict ↔ conflictFacts check_c06d4353a3e2_35 e :=
  conflict_iff check_c06d4353a3e2_35 e
example : tests check_c06d4353a3e2_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第三十七条（节选）　禁止组织、胁迫、诱骗、利用女性从事街头乞讨等损害其身心健康的行为。
直接禁止行为
-/
def check_c06d4353a3e2_37 : Rule := ⟨.direct, "", "", "组织、胁迫、诱骗、利用女性从事街头乞讨等损害其身心健康的行为"⟩
theorem rule_c06d4353a3e2_37 (e : Evidence) :
    review check_c06d4353a3e2_37 e = .conflict ↔ conflictFacts check_c06d4353a3e2_37 e :=
  conflict_iff check_c06d4353a3e2_37 e
example : tests check_c06d4353a3e2_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第四十条（节选）　禁止对共同生活的妇女实施任何形式的家庭暴力。
直接禁止行为
-/
def check_c06d4353a3e2_40 : Rule := ⟨.direct, "", "", "对共同生活的妇女实施任何形式的家庭暴力"⟩
theorem rule_c06d4353a3e2_40 (e : Evidence) :
    review check_c06d4353a3e2_40 e = .conflict ↔ conflictFacts check_c06d4353a3e2_40 e :=
  conflict_iff check_c06d4353a3e2_40 e
example : tests check_c06d4353a3e2_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十七条（节选）　任何部门、单位或者个人不得以任何理由克扣、挪用、截留和拖欠教师的工资及按有关规定享受的津贴、补贴。
直接禁止行为
-/
def check_6ebbc5830e5a_17 : Rule := ⟨.direct, "任何部门、单位或者个人", "", "以任何理由克扣、挪用、截留和拖欠教师的工资及按有关规定享受的津贴、补贴"⟩
theorem rule_6ebbc5830e5a_17 (e : Evidence) :
    review check_6ebbc5830e5a_17 e = .conflict ↔ conflictFacts check_6ebbc5830e5a_17 e :=
  conflict_iff check_6ebbc5830e5a_17 e
example : tests check_6ebbc5830e5a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第十九条（节选）　学校、幼儿园教职员工不得对未成年人实施体罚、变相体罚或者其他侮辱人格尊严的行为。
直接禁止行为
-/
def check_4bf38e4a815f_19 : Rule := ⟨.direct, "学校、幼儿园教职员工", "", "对未成年人实施体罚、变相体罚或者其他侮辱人格尊严的行为"⟩
theorem rule_4bf38e4a815f_19 (e : Evidence) :
    review check_4bf38e4a815f_19 e = .conflict ↔ conflictFacts check_4bf38e4a815f_19 e :=
  conflict_iff check_4bf38e4a815f_19 e
example : tests check_4bf38e4a815f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第四十条（节选）　任何人不得在学校、幼儿园、婴幼儿照护服务机构、儿童福利机构等未成年人集中活动的公共场所吸烟、饮酒。
直接禁止行为
-/
def check_4bf38e4a815f_40 : Rule := ⟨.direct, "任何人", "", "在学校、幼儿园、婴幼儿照护服务机构、儿童福利机构等未成年人集中活动的公共场所吸烟、饮酒"⟩
theorem rule_4bf38e4a815f_40 (e : Evidence) :
    review check_4bf38e4a815f_40 e = .conflict ↔ conflictFacts check_4bf38e4a815f_40 e :=
  conflict_iff check_4bf38e4a815f_40 e
example : tests check_4bf38e4a815f_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第二十五条（节选）　村民委员会成员及其近亲属不得担任村务监督委员会成员。
直接禁止行为
-/
def check_d25459ebc595_25 : Rule := ⟨.direct, "村民委员会成员及其近亲属", "", "担任村务监督委员会成员"⟩
theorem rule_d25459ebc595_25 (e : Evidence) :
    review check_d25459ebc595_25 e = .conflict ↔ conflictFacts check_d25459ebc595_25 e :=
  conflict_iff check_d25459ebc595_25 e
example : tests check_d25459ebc595_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第二十四条（节选）　区内各院校在招生、入学等方面不得歧视残疾学生。
直接禁止行为
-/
def check_1dfd55235607_24 : Rule := ⟨.direct, "区内各院校在招生、入学等方面", "", "歧视残疾学生"⟩
theorem rule_1dfd55235607_24 (e : Evidence) :
    review check_1dfd55235607_24 e = .conflict ↔ conflictFacts check_1dfd55235607_24 e :=
  conflict_iff check_1dfd55235607_24 e
example : tests check_1dfd55235607_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十七条（节选）　禁止在崩塌、滑坡危险区和山洪、泥石流易发区从事取土、挖砂、采石、采矿等可能造成水土流失的活动。
直接禁止行为
-/
def check_e236ca883642_17 : Rule := ⟨.direct, "", "", "在崩塌、滑坡危险区和山洪、泥石流易发区从事取土、挖砂、采石、采矿等可能造成水土流失的活动"⟩
theorem rule_e236ca883642_17 (e : Evidence) :
    review check_e236ca883642_17 e = .conflict ↔ conflictFacts check_e236ca883642_17 e :=
  conflict_iff check_e236ca883642_17 e
example : tests check_e236ca883642_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十八条（节选）　禁止在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_e236ca883642_18 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动"⟩
theorem rule_e236ca883642_18 (e : Evidence) :
    review check_e236ca883642_18 e = .conflict ↔ conflictFacts check_e236ca883642_18 e :=
  conflict_iff check_e236ca883642_18 e
example : tests check_e236ca883642_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十二条（节选）　不得擅自拆除、更换取水计量设施。
擅自行为限制
-/
def check_2a384ddce6c1_22 : Rule := ⟨.unilateral, "", "擅自", "拆除、更换取水计量设施"⟩
theorem rule_2a384ddce6c1_22 (e : Evidence) :
    review check_2a384ddce6c1_22 e = .conflict ↔ conflictFacts check_2a384ddce6c1_22 e :=
  conflict_iff check_2a384ddce6c1_22 e
example : tests check_2a384ddce6c1_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十九条（节选）　任何单位和个人引水、截（蓄）水、排水，不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_2a384ddce6c1_29 : Rule := ⟨.direct, "任何单位和个人引水、截（蓄）水、排水，", "", "损害公共利益和他人的合法权益"⟩
theorem rule_2a384ddce6c1_29 (e : Evidence) :
    review check_2a384ddce6c1_29 e = .conflict ↔ conflictFacts check_2a384ddce6c1_29 e :=
  conflict_iff check_2a384ddce6c1_29 e
example : tests check_2a384ddce6c1_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十四条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_2a384ddce6c1_34 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_2a384ddce6c1_34 (e : Evidence) :
    review check_2a384ddce6c1_34 e = .conflict ↔ conflictFacts check_2a384ddce6c1_34 e :=
  conflict_iff check_2a384ddce6c1_34 e
example : tests check_2a384ddce6c1_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十七条（节选）　禁止围垦河道和开发冰川。
直接禁止行为
-/
def check_2a384ddce6c1_37 : Rule := ⟨.direct, "", "", "围垦河道和开发冰川"⟩
theorem rule_2a384ddce6c1_37 (e : Evidence) :
    review check_2a384ddce6c1_37 e = .conflict ↔ conflictFacts check_2a384ddce6c1_37 e :=
  conflict_iff check_2a384ddce6c1_37 e
example : tests check_2a384ddce6c1_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十四条（节选）　经营者向消费者提供商品或者服务不得利用格式条款等方式设定不公平不合理的交易条件、免除经营者的责任、增加消费者的义务、排除消费者的权利等；
直接禁止行为
-/
def check_eb986fca3ed3_14 : Rule := ⟨.direct, "经营者向消费者提供商品或者服务", "", "利用格式条款等方式设定不公平不合理的交易条件、免除经营者的责任、增加消费者的义务、排除消费者的权利等"⟩
theorem rule_eb986fca3ed3_14 (e : Evidence) :
    review check_eb986fca3ed3_14 e = .conflict ↔ conflictFacts check_eb986fca3ed3_14 e :=
  conflict_iff check_eb986fca3ed3_14 e
example : tests check_eb986fca3ed3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二十六条（节选）　经营者不得以其他购货凭证或者服务单据替代发票。
直接禁止行为
-/
def check_eb986fca3ed3_26 : Rule := ⟨.direct, "经营者", "", "以其他购货凭证或者服务单据替代发票"⟩
theorem rule_eb986fca3ed3_26 (e : Evidence) :
    review check_eb986fca3ed3_26 e = .conflict ↔ conflictFacts check_eb986fca3ed3_26 e :=
  conflict_iff check_eb986fca3ed3_26 e
example : tests check_eb986fca3ed3_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二十七条（节选）　经营者不得拒绝消费者对计量器具的检查要求。
直接禁止行为
-/
def check_eb986fca3ed3_27 : Rule := ⟨.direct, "经营者", "", "拒绝消费者对计量器具的检查要求"⟩
theorem rule_eb986fca3ed3_27 (e : Evidence) :
    review check_eb986fca3ed3_27 e = .conflict ↔ conflictFacts check_eb986fca3ed3_27 e :=
  conflict_iff check_eb986fca3ed3_27 e
example : tests check_eb986fca3ed3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第三十条（节选）　经营者不得泄露、出售或者非法向他人提供消费者个人信息。
直接禁止行为
-/
def check_eb986fca3ed3_30 : Rule := ⟨.direct, "经营者", "", "泄露、出售或者非法向他人提供消费者个人信息"⟩
theorem rule_eb986fca3ed3_30 (e : Evidence) :
    review check_eb986fca3ed3_30 e = .conflict ↔ conflictFacts check_eb986fca3ed3_30 e :=
  conflict_iff check_eb986fca3ed3_30 e
example : tests check_eb986fca3ed3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十三条（节选）　禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞。
直接禁止行为
-/
def check_aa2f8c3a4e9c_23 : Rule := ⟨.direct, "", "", "使用炸鱼、毒鱼、电鱼等破坏渔业资源和渔业水域生态环境的方法进行捕捞"⟩
theorem rule_aa2f8c3a4e9c_23 (e : Evidence) :
    review check_aa2f8c3a4e9c_23 e = .conflict ↔ conflictFacts check_aa2f8c3a4e9c_23 e :=
  conflict_iff check_aa2f8c3a4e9c_23 e
example : tests check_aa2f8c3a4e9c_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第二十六条（节选）　机关、团体、部队、厂矿、企业等非渔业生产单位和个人不得从事渔业捕捞。
直接禁止行为
-/
def check_aa2f8c3a4e9c_26 : Rule := ⟨.direct, "机关、团体、部队、厂矿、企业等非渔业生产单位和个人", "", "从事渔业捕捞"⟩
theorem rule_aa2f8c3a4e9c_26 (e : Evidence) :
    review check_aa2f8c3a4e9c_26 e = .conflict ↔ conflictFacts check_aa2f8c3a4e9c_26 e :=
  conflict_iff check_aa2f8c3a4e9c_26 e
example : tests check_aa2f8c3a4e9c_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第十五条（节选）　无偿献血证不得伪造、涂改、转让、出租、出借。
直接禁止行为
-/
def check_942944ab0fa6_15 : Rule := ⟨.direct, "无偿献血证", "", "伪造、涂改、转让、出租、出借"⟩
theorem rule_942944ab0fa6_15 (e : Evidence) :
    review check_942944ab0fa6_15 e = .conflict ↔ conflictFacts check_942944ab0fa6_15 e :=
  conflict_iff check_942944ab0fa6_15 e
example : tests check_942944ab0fa6_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第二十条（节选）　禁止转让、伪造或者变造畜禽标识。
直接禁止行为
-/
def check_ba9b2324490a_20 : Rule := ⟨.direct, "", "", "转让、伪造或者变造畜禽标识"⟩
theorem rule_ba9b2324490a_20 (e : Evidence) :
    review check_ba9b2324490a_20 e = .conflict ↔ conflictFacts check_ba9b2324490a_20 e :=
  conflict_iff check_ba9b2324490a_20 e
example : tests check_ba9b2324490a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第二十九条（节选）　禁止生产经营假、劣种子。
直接禁止行为
-/
def check_ff32757226c4_29 : Rule := ⟨.direct, "", "", "生产经营假、劣种子"⟩
theorem rule_ff32757226c4_29 (e : Evidence) :
    review check_ff32757226c4_29 e = .conflict ↔ conflictFacts check_ff32757226c4_29 e :=
  conflict_iff check_ff32757226c4_29 e
example : tests check_ff32757226c4_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第七条（节选）　禁止危害国家安全、损害社会公共利益、危害人体健康、违背科研诚信和科技伦理的科学技术研究开发和应用活动。
直接禁止行为
-/
def check_54079843570b_7 : Rule := ⟨.direct, "", "", "危害国家安全、损害社会公共利益、危害人体健康、违背科研诚信和科技伦理的科学技术研究开发和应用活动"⟩
theorem rule_54079843570b_7 (e : Evidence) :
    review check_54079843570b_7 e = .conflict ↔ conflictFacts check_54079843570b_7 e :=
  conflict_iff check_54079843570b_7 e
example : tests check_54079843570b_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十一条（节选）　禁止以任何方式和手段不公正对待科学技术人员及其科技成果。
直接禁止行为
-/
def check_54079843570b_31 : Rule := ⟨.direct, "", "", "以任何方式和手段不公正对待科学技术人员及其科技成果"⟩
theorem rule_54079843570b_31 (e : Evidence) :
    review check_54079843570b_31 e = .conflict ↔ conflictFacts check_54079843570b_31 e :=
  conflict_iff check_54079843570b_31 e
example : tests check_54079843570b_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十四条（节选）　不得将人才荣誉性称号作为承担各类科学技术计划项目、获得科学技术奖励、评定职称、聘用岗位、确定薪酬待遇的限制性条件。
直接禁止行为
-/
def check_54079843570b_34 : Rule := ⟨.direct, "", "", "将人才荣誉性称号作为承担各类科学技术计划项目、获得科学技术奖励、评定职称、聘用岗位、确定薪酬待遇的限制性条件"⟩
theorem rule_54079843570b_34 (e : Evidence) :
    review check_54079843570b_34 e = .conflict ↔ conflictFacts check_54079843570b_34 e :=
  conflict_iff check_54079843570b_34 e
example : tests check_54079843570b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第八条（节选）　统计机构和统计人员依法独立行使统计调查权、报告权、监督权，任何单位和个人不得阻挠和拒绝。
直接禁止行为
-/
def check_e43192586c54_8 : Rule := ⟨.direct, "统计机构和统计人员依法独立行使统计调查权、报告权、监督权，任何单位和个人", "", "阻挠和拒绝"⟩
theorem rule_e43192586c54_8 (e : Evidence) :
    review check_e43192586c54_8 e = .conflict ↔ conflictFacts check_e43192586c54_8 e :=
  conflict_iff check_e43192586c54_8 e
example : tests check_e43192586c54_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第四十一条（节选）　检查对象不得拒绝、隐匿或者提供不真实的资料。
直接禁止行为
-/
def check_e43192586c54_41 : Rule := ⟨.direct, "检查对象", "", "拒绝、隐匿或者提供不真实的资料"⟩
theorem rule_e43192586c54_41 (e : Evidence) :
    review check_e43192586c54_41 e = .conflict ↔ conflictFacts check_e43192586c54_41 e :=
  conflict_iff check_e43192586c54_41 e
example : tests check_e43192586c54_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二十六条（节选）　各级人民政府安排用于草原建设的资金，任何单位或者个人不得截留、挪用。
直接禁止行为
-/
def check_8d22e6f31869_26 : Rule := ⟨.direct, "各级人民政府安排用于草原建设的资金，任何单位或者个人", "", "截留、挪用"⟩
theorem rule_8d22e6f31869_26 (e : Evidence) :
    review check_8d22e6f31869_26 e = .conflict ↔ conflictFacts check_8d22e6f31869_26 e :=
  conflict_iff check_8d22e6f31869_26 e
example : tests check_8d22e6f31869_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第十一条（节选）　河道整治计划用地和规划建设的堤防用地范围内的土地，不得建设与防洪无关的工程设施。
直接禁止行为
-/
def check_ccf0a55f88fc_11 : Rule := ⟨.direct, "河道整治计划用地和规划建设的堤防用地范围内的土地，", "", "建设与防洪无关的工程设施"⟩
theorem rule_ccf0a55f88fc_11 (e : Evidence) :
    review check_ccf0a55f88fc_11 e = .conflict ↔ conflictFacts check_ccf0a55f88fc_11 e :=
  conflict_iff check_ccf0a55f88fc_11 e
example : tests check_ccf0a55f88fc_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第十五条（节选）　禁止在崩塌滑坡危险区和泥石流易发区从事取土、挖沙、采石等活动。
直接禁止行为
-/
def check_ccf0a55f88fc_15 : Rule := ⟨.direct, "", "", "在崩塌滑坡危险区和泥石流易发区从事取土、挖沙、采石等活动"⟩
theorem rule_ccf0a55f88fc_15 (e : Evidence) :
    review check_ccf0a55f88fc_15 e = .conflict ↔ conflictFacts check_ccf0a55f88fc_15 e :=
  conflict_iff check_ccf0a55f88fc_15 e
example : tests check_ccf0a55f88fc_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第十六条（节选）　护堤护岸林木由河道所在地人民政府组织营造和管理，任何单位和个人不得任意砍伐。
直接禁止行为
-/
def check_ccf0a55f88fc_16 : Rule := ⟨.direct, "护堤护岸林木由河道所在地人民政府组织营造和管理，任何单位和个人", "", "任意砍伐"⟩
theorem rule_ccf0a55f88fc_16 (e : Evidence) :
    review check_ccf0a55f88fc_16 e = .conflict ↔ conflictFacts check_ccf0a55f88fc_16 e :=
  conflict_iff check_ccf0a55f88fc_16 e
example : tests check_ccf0a55f88fc_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第十八条（节选）　禁止破坏、侵占、毁坏堤防、护岸、水闸、泵站等防洪工程设施和水文、气象、通讯、测量标志等设施。
直接禁止行为
-/
def check_ccf0a55f88fc_18 : Rule := ⟨.direct, "", "", "破坏、侵占、毁坏堤防、护岸、水闸、泵站等防洪工程设施和水文、气象、通讯、测量标志等设施"⟩
theorem rule_ccf0a55f88fc_18 (e : Evidence) :
    review check_ccf0a55f88fc_18 e = .conflict ↔ conflictFacts check_ccf0a55f88fc_18 e :=
  conflict_iff check_ccf0a55f88fc_18 e
example : tests check_ccf0a55f88fc_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第三十条（节选）　禁止在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_ded72bf6e466_30 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动"⟩
theorem rule_ded72bf6e466_30 (e : Evidence) :
    review check_ded72bf6e466_30 e = .conflict ↔ conflictFacts check_ded72bf6e466_30 e :=
  conflict_iff check_ded72bf6e466_30 e
example : tests check_ded72bf6e466_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第三十一条（节选）　禁止使用国家明令淘汰的工艺、设备、产品和技术。
直接禁止行为
-/
def check_ded72bf6e466_31 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的工艺、设备、产品和技术"⟩
theorem rule_ded72bf6e466_31 (e : Evidence) :
    review check_ded72bf6e466_31 e = .conflict ↔ conflictFacts check_ded72bf6e466_31 e :=
  conflict_iff check_ded72bf6e466_31 e
example : tests check_ded72bf6e466_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十二条（节选）　未订立劳动合同且未进行用工实名制登记人员，不得进入现场施工。
直接禁止行为
-/
def check_06ac4c5cfcec_22 : Rule := ⟨.direct, "未订立劳动合同且未进行用工实名制登记人员，", "", "进入现场施工"⟩
theorem rule_06ac4c5cfcec_22 (e : Evidence) :
    review check_06ac4c5cfcec_22 e = .conflict ↔ conflictFacts check_06ac4c5cfcec_22 e :=
  conflict_iff check_06ac4c5cfcec_22 e
example : tests check_06ac4c5cfcec_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十六条（节选）　工程造价咨询、监理、工程质量检测等中介服务机构不得同时接受发包方和承包方对同一工程项目的咨询服务；
直接禁止行为
-/
def check_06ac4c5cfcec_26 : Rule := ⟨.direct, "工程造价咨询、监理、工程质量检测等中介服务机构", "", "同时接受发包方和承包方对同一工程项目的咨询服务"⟩
theorem rule_06ac4c5cfcec_26 (e : Evidence) :
    review check_06ac4c5cfcec_26 e = .conflict ↔ conflictFacts check_06ac4c5cfcec_26 e :=
  conflict_iff check_06ac4c5cfcec_26 e
example : tests check_06ac4c5cfcec_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十四条（节选）　招标代理机构及其工作人员不得向任何单位和个人泄露与其所承接业务有关的信息。
直接禁止行为
-/
def check_06ac4c5cfcec_34 : Rule := ⟨.direct, "招标代理机构及其工作人员", "", "向任何单位和个人泄露与其所承接业务有关的信息"⟩
theorem rule_06ac4c5cfcec_34 (e : Evidence) :
    review check_06ac4c5cfcec_34 e = .conflict ↔ conflictFacts check_06ac4c5cfcec_34 e :=
  conflict_iff check_06ac4c5cfcec_34 e
example : tests check_06ac4c5cfcec_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十八条（节选）　不符合的，禁止使用和安装。
直接禁止行为
-/
def check_06ac4c5cfcec_38 : Rule := ⟨.direct, "不符合的，", "", "使用和安装"⟩
theorem rule_06ac4c5cfcec_38 (e : Evidence) :
    review check_06ac4c5cfcec_38 e = .conflict ↔ conflictFacts check_06ac4c5cfcec_38 e :=
  conflict_iff check_06ac4c5cfcec_38 e
example : tests check_06ac4c5cfcec_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第十七条（节选）　南北山绿化区域依法实行封育禁牧制度，任何单位和个人不得在封育禁牧区域内放牧。
直接禁止行为
-/
def check_c480ad08e44b_17 : Rule := ⟨.direct, "南北山绿化区域依法实行封育禁牧制度，任何单位和个人", "", "在封育禁牧区域内放牧"⟩
theorem rule_c480ad08e44b_17 (e : Evidence) :
    review check_c480ad08e44b_17 e = .conflict ↔ conflictFacts check_c480ad08e44b_17 e :=
  conflict_iff check_c480ad08e44b_17 e
example : tests check_c480ad08e44b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第十条（节选）　县级以上人民政府文化市场行政主管部门不得以任何理由许可不符合法定条件的申请人从事文化经营活动。
直接禁止行为
-/
def check_b62d991f8e76_10 : Rule := ⟨.direct, "县级以上人民政府文化市场行政主管部门", "", "以任何理由许可不符合法定条件的申请人从事文化经营活动"⟩
theorem rule_b62d991f8e76_10 (e : Evidence) :
    review check_b62d991f8e76_10 e = .conflict ↔ conflictFacts check_b62d991f8e76_10 e :=
  conflict_iff check_b62d991f8e76_10 e
example : tests check_b62d991f8e76_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十条（节选）　不得强迫、欺骗消费者接受服务、购买商品。
直接禁止行为
-/
def check_b62d991f8e76_20 : Rule := ⟨.direct, "", "", "强迫、欺骗消费者接受服务、购买商品"⟩
theorem rule_b62d991f8e76_20 (e : Evidence) :
    review check_b62d991f8e76_20 e = .conflict ↔ conflictFacts check_b62d991f8e76_20 e :=
  conflict_iff check_b62d991f8e76_20 e
example : tests check_b62d991f8e76_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十五条（节选）　每个包厢、包间内不得再设包厢、包间或者隔断。
直接禁止行为
-/
def check_b62d991f8e76_25 : Rule := ⟨.direct, "每个包厢、包间内", "", "再设包厢、包间或者隔断"⟩
theorem rule_b62d991f8e76_25 (e : Evidence) :
    review check_b62d991f8e76_25 e = .conflict ↔ conflictFacts check_b62d991f8e76_25 e :=
  conflict_iff check_b62d991f8e76_25 e
example : tests check_b62d991f8e76_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第二十七条（节选）　互联网上网服务营业场所不得为上网消费者提供住宿服务。
直接禁止行为
-/
def check_b62d991f8e76_27 : Rule := ⟨.direct, "互联网上网服务营业场所", "", "为上网消费者提供住宿服务"⟩
theorem rule_b62d991f8e76_27 (e : Evidence) :
    review check_b62d991f8e76_27 e = .conflict ↔ conflictFacts check_b62d991f8e76_27 e :=
  conflict_iff check_b62d991f8e76_27 e
example : tests check_b62d991f8e76_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三十三条（节选）　任何单位和个人都有保护旅游资源和设施的义务，不得在旅游景区(点)规划范围内从事采矿、采砂、取土、砍伐树木、排放污染物等影响旅游环境、破坏旅游资源和公共设施的活动。
直接禁止行为
-/
def check_88912db05c36_33 : Rule := ⟨.direct, "任何单位和个人都有保护旅游资源和设施的义务，", "", "在旅游景区(点)规划范围内从事采矿、采砂、取土、砍伐树木、排放污染物等影响旅游环境、破坏旅游资源和公共设施的活动"⟩
theorem rule_88912db05c36_33 (e : Evidence) :
    review check_88912db05c36_33 e = .conflict ↔ conflictFacts check_88912db05c36_33 e :=
  conflict_iff check_88912db05c36_33 e
example : tests check_88912db05c36_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第三十六条（节选）　取得的国有旅游资源经营权受法律保护，任何单位和个人不得侵害其合法权益。
直接禁止行为
-/
def check_88912db05c36_36 : Rule := ⟨.direct, "取得的国有旅游资源经营权受法律保护，任何单位和个人", "", "侵害其合法权益"⟩
theorem rule_88912db05c36_36 (e : Evidence) :
    review check_88912db05c36_36 e = .conflict ↔ conflictFacts check_88912db05c36_36 e :=
  conflict_iff check_88912db05c36_36 e
example : tests check_88912db05c36_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第六十一条（节选）　县级以上人民政府旅游及有关部门为旅游者办理有关旅行手续，不得收取任何费用。
直接禁止行为
-/
def check_88912db05c36_61 : Rule := ⟨.direct, "县级以上人民政府旅游及有关部门为旅游者办理有关旅行手续，", "", "收取任何费用"⟩
theorem rule_88912db05c36_61 (e : Evidence) :
    review check_88912db05c36_61 e = .conflict ↔ conflictFacts check_88912db05c36_61 e :=
  conflict_iff check_88912db05c36_61 e
example : tests check_88912db05c36_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第七十四条（节选）　如实说明情况并提供文件、资料，不得拒绝、阻碍和隐瞒。
直接禁止行为
-/
def check_88912db05c36_74 : Rule := ⟨.direct, "如实说明情况并提供文件、资料，", "", "拒绝、阻碍和隐瞒"⟩
theorem rule_88912db05c36_74 (e : Evidence) :
    review check_88912db05c36_74 e = .conflict ↔ conflictFacts check_88912db05c36_74 e :=
  conflict_iff check_88912db05c36_74 e
example : tests check_88912db05c36_74 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十五条（节选）　禁止伪造、仿制、出借无线电台执照。
直接禁止行为
-/
def check_0bb85db506d1_25 : Rule := ⟨.direct, "", "", "伪造、仿制、出借无线电台执照"⟩
theorem rule_0bb85db506d1_25 (e : Evidence) :
    review check_0bb85db506d1_25 e = .conflict ↔ conflictFacts check_0bb85db506d1_25 e :=
  conflict_iff check_0bb85db506d1_25 e
example : tests check_0bb85db506d1_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第三十三条（节选）　禁止对蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备加装发射天线或者射频功率放大器。
直接禁止行为
-/
def check_0bb85db506d1_33 : Rule := ⟨.direct, "", "", "对蓝牙设备、模型无线电遥控设备、无线局域网设备等微功率短距离无线电发射设备加装发射天线或者射频功率放大器"⟩
theorem rule_0bb85db506d1_33 (e : Evidence) :
    review check_0bb85db506d1_33 e = .conflict ↔ conflictFacts check_0bb85db506d1_33 e :=
  conflict_iff check_0bb85db506d1_33 e
example : tests check_0bb85db506d1_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第八条（节选）　村民委员会主任、副主任、委员正式候选人不得担任村民选举委员会成员职务。
直接禁止行为
-/
def check_86caae73d734_8 : Rule := ⟨.direct, "村民委员会主任、副主任、委员正式候选人", "", "担任村民选举委员会成员职务"⟩
theorem rule_86caae73d734_8 (e : Evidence) :
    review check_86caae73d734_8 e = .conflict ↔ conflictFacts check_86caae73d734_8 e :=
  conflict_iff check_86caae73d734_8 e
example : tests check_86caae73d734_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第十三条（节选）　已在居住地进行选民登记的，不得再到户籍所在地进行选民登记。
直接禁止行为
-/
def check_86caae73d734_13 : Rule := ⟨.direct, "已在居住地进行选民登记的，", "", "再到户籍所在地进行选民登记"⟩
theorem rule_86caae73d734_13 (e : Evidence) :
    review check_86caae73d734_13 e = .conflict ↔ conflictFacts check_86caae73d734_13 e :=
  conflict_iff check_86caae73d734_13 e
example : tests check_86caae73d734_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第十七条（节选）　村民委员会成员之间不得有配偶和直系亲属关系。
直接禁止行为
-/
def check_86caae73d734_17 : Rule := ⟨.direct, "村民委员会成员之间", "", "有配偶和直系亲属关系"⟩
theorem rule_86caae73d734_17 (e : Evidence) :
    review check_86caae73d734_17 e = .conflict ↔ conflictFacts check_86caae73d734_17 e :=
  conflict_iff check_86caae73d734_17 e
example : tests check_86caae73d734_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十三条（节选）　候选人及其配偶、直系亲属不得担任唱票人、监票人、计票人。
直接禁止行为
-/
def check_86caae73d734_23 : Rule := ⟨.direct, "候选人及其配偶、直系亲属", "", "担任唱票人、监票人、计票人"⟩
theorem rule_86caae73d734_23 (e : Evidence) :
    review check_86caae73d734_23 e = .conflict ↔ conflictFacts check_86caae73d734_23 e :=
  conflict_iff check_86caae73d734_23 e
example : tests check_86caae73d734_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第二十九条（节选）　在民用机场规划用地保护区域内，禁止修建影响飞行安全的建筑物、构筑物、障碍物或者其他设施。
直接禁止行为
-/
def check_655d09f74285_29 : Rule := ⟨.direct, "在民用机场规划用地保护区域内，", "", "修建影响飞行安全的建筑物、构筑物、障碍物或者其他设施"⟩
theorem rule_655d09f74285_29 (e : Evidence) :
    review check_655d09f74285_29 e = .conflict ↔ conflictFacts check_655d09f74285_29 e :=
  conflict_iff check_655d09f74285_29 e
example : tests check_655d09f74285_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第三十条（节选）　在民用机场规划用地保护区域内，禁止放养牲畜、狩猎、晾晒谷物、教练驾驶车辆。
直接禁止行为
-/
def check_655d09f74285_30 : Rule := ⟨.direct, "在民用机场规划用地保护区域内，", "", "放养牲畜、狩猎、晾晒谷物、教练驾驶车辆"⟩
theorem rule_655d09f74285_30 (e : Evidence) :
    review check_655d09f74285_30 e = .conflict ↔ conflictFacts check_655d09f74285_30 e :=
  conflict_iff check_655d09f74285_30 e
example : tests check_655d09f74285_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第五十条（节选）　任何单位和个人使用的无线电台和其他仪器、装置不得妨碍民用航空无线电专用频率的正常使用。
直接禁止行为
-/
def check_655d09f74285_50 : Rule := ⟨.direct, "任何单位和个人使用的无线电台和其他仪器、装置", "", "妨碍民用航空无线电专用频率的正常使用"⟩
theorem rule_655d09f74285_50 (e : Evidence) :
    review check_655d09f74285_50 e = .conflict ↔ conflictFacts check_655d09f74285_50 e :=
  conflict_iff check_655d09f74285_50 e
example : tests check_655d09f74285_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三十九条（节选）　未进行或者未通过气候可行性论证的规划和建设项目，不得审批或者核准。
直接禁止行为
-/
def check_94a51d5fa0e1_39 : Rule := ⟨.direct, "未进行或者未通过气候可行性论证的规划和建设项目，", "", "审批或者核准"⟩
theorem rule_94a51d5fa0e1_39 (e : Evidence) :
    review check_94a51d5fa0e1_39 e = .conflict ↔ conflictFacts check_94a51d5fa0e1_39 e :=
  conflict_iff check_94a51d5fa0e1_39 e
example : tests check_94a51d5fa0e1_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十八条（节选）　不得擅自转播、转载其他来源的本自治区气象预报或者更改气象预报内容。
擅自行为限制
-/
def check_dab0a617fa17_18 : Rule := ⟨.unilateral, "", "擅自", "转播、转载其他来源的本自治区气象预报或者更改气象预报内容"⟩
theorem rule_dab0a617fa17_18 (e : Evidence) :
    review check_dab0a617fa17_18 e = .conflict ↔ conflictFacts check_dab0a617fa17_18 e :=
  conflict_iff check_dab0a617fa17_18 e
example : tests check_dab0a617fa17_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十七条（节选）　公益性水利工程的管理单位不得从事经营活动；
直接禁止行为
-/
def check_f40b13485c62_27 : Rule := ⟨.direct, "公益性水利工程的管理单位", "", "从事经营活动"⟩
theorem rule_f40b13485c62_27 (e : Evidence) :
    review check_f40b13485c62_27 e = .conflict ↔ conflictFacts check_f40b13485c62_27 e :=
  conflict_iff check_f40b13485c62_27 e
example : tests check_f40b13485c62_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第十九条（节选）　禁止企业事业单位和其他生产经营者未依法取得排污许可证或者违反排污许可证的规定排放水污染物。
直接禁止行为
-/
def check_1b3607fc53e0_19 : Rule := ⟨.direct, "", "", "企业事业单位和其他生产经营者未依法取得排污许可证或者违反排污许可证的规定排放水污染物"⟩
theorem rule_1b3607fc53e0_19 (e : Evidence) :
    review check_1b3607fc53e0_19 e = .conflict ↔ conflictFacts check_1b3607fc53e0_19 e :=
  conflict_iff check_1b3607fc53e0_19 e
example : tests check_1b3607fc53e0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第三十五条（节选）　已实行雨污分流的区域，任何单位和个人不得向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废物。
直接禁止行为
-/
def check_1b3607fc53e0_35 : Rule := ⟨.direct, "已实行雨污分流的区域，任何单位和个人", "", "向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废物"⟩
theorem rule_1b3607fc53e0_35 (e : Evidence) :
    review check_1b3607fc53e0_35 e = .conflict ↔ conflictFacts check_1b3607fc53e0_35 e :=
  conflict_iff check_1b3607fc53e0_35 e
example : tests check_1b3607fc53e0_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第五十五条（节选）　国家综合性消防救援队、专职消防队参加火灾扑救、应急救援，不得收取任何费用。
直接禁止行为
-/
def check_a62c00e7ea04_55 : Rule := ⟨.direct, "国家综合性消防救援队、专职消防队参加火灾扑救、应急救援，", "", "收取任何费用"⟩
theorem rule_a62c00e7ea04_55 (e : Evidence) :
    review check_a62c00e7ea04_55 e = .conflict ↔ conflictFacts check_a62c00e7ea04_55 e :=
  conflict_iff check_a62c00e7ea04_55 e
example : tests check_a62c00e7ea04_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十三条（节选）　住房城乡建设主管部门、消防救援机构及其工作人员进行消防设计审查、消防验收、备案抽查、消防安全检查等，不得收取任何费用。
直接禁止行为
-/
def check_a62c00e7ea04_63 : Rule := ⟨.direct, "住房城乡建设主管部门、消防救援机构及其工作人员进行消防设计审查、消防验收、备案抽查、消防安全检查等，", "", "收取任何费用"⟩
theorem rule_a62c00e7ea04_63 (e : Evidence) :
    review check_a62c00e7ea04_63 e = .conflict ↔ conflictFacts check_a62c00e7ea04_63 e :=
  conflict_iff check_a62c00e7ea04_63 e
example : tests check_a62c00e7ea04_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十六条（节选）　禁止乱挖滥采、破坏矿产资源。
直接禁止行为
-/
def check_94352a7cabee_46 : Rule := ⟨.direct, "", "", "乱挖滥采、破坏矿产资源"⟩
theorem rule_94352a7cabee_46 (e : Evidence) :
    review check_94352a7cabee_46 e = .conflict ↔ conflictFacts check_94352a7cabee_46 e :=
  conflict_iff check_94352a7cabee_46 e
example : tests check_94352a7cabee_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十三条（节选）　任何公民、法人和其他组织不得擅自建立或者使用非法定信道进行国际联网。
擅自行为限制
-/
def check_40f5add89353_13 : Rule := ⟨.unilateral, "任何公民、法人和其他组织", "擅自", "建立或者使用非法定信道进行国际联网"⟩
theorem rule_40f5add89353_13 (e : Evidence) :
    review check_40f5add89353_13 e = .conflict ↔ conflictFacts check_40f5add89353_13 e :=
  conflict_iff check_40f5add89353_13 e
example : tests check_40f5add89353_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十七条（节选）　用户不提供真实身份信息的，网络运营者不得与其签订协议或者为其提供相关服务。
直接禁止行为
-/
def check_40f5add89353_17 : Rule := ⟨.direct, "用户不提供真实身份信息的，网络运营者", "", "与其签订协议或者为其提供相关服务"⟩
theorem rule_40f5add89353_17 (e : Evidence) :
    review check_40f5add89353_17 e = .conflict ↔ conflictFacts check_40f5add89353_17 e :=
  conflict_iff check_40f5add89353_17 e
example : tests check_40f5add89353_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第十九条（节选）　职工代表依法行使职权，任何组织和个人不得进行压制、阻挠和打击报复。
直接禁止行为
-/
def check_573444d651a1_19 : Rule := ⟨.direct, "职工代表依法行使职权，任何组织和个人", "", "进行压制、阻挠和打击报复"⟩
theorem rule_573444d651a1_19 (e : Evidence) :
    review check_573444d651a1_19 e = .conflict ↔ conflictFacts check_573444d651a1_19 e :=
  conflict_iff check_573444d651a1_19 e
example : tests check_573444d651a1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第二十四条（节选）　行政执法辅助人员不得从事行政执法。
直接禁止行为
-/
def check_d6e4d08b4c84_24 : Rule := ⟨.direct, "行政执法辅助人员", "", "从事行政执法"⟩
theorem rule_d6e4d08b4c84_24 (e : Evidence) :
    review check_d6e4d08b4c84_24 e = .conflict ↔ conflictFacts check_d6e4d08b4c84_24 e :=
  conflict_iff check_d6e4d08b4c84_24 e
example : tests check_d6e4d08b4c84_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十三条（节选）　从事施工、生产、种植树木等活动，不得危及通信设施的安全或者妨碍线路畅通；
直接禁止行为
-/
def check_6c815ebee569_23 : Rule := ⟨.direct, "从事施工、生产、种植树木等活动，", "", "危及通信设施的安全或者妨碍线路畅通"⟩
theorem rule_6c815ebee569_23 (e : Evidence) :
    review check_6c815ebee569_23 e = .conflict ↔ conflictFacts check_6c815ebee569_23 e :=
  conflict_iff check_6c815ebee569_23 e
example : tests check_6c815ebee569_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三十四条（节选）　自治区通信主管部门及其委托的专业机构的工作人员不得泄露被检查单位的国家秘密、商业秘密、工作秘密、技术秘密和个人隐私。
直接禁止行为
-/
def check_6c815ebee569_34 : Rule := ⟨.direct, "自治区通信主管部门及其委托的专业机构的工作人员", "", "泄露被检查单位的国家秘密、商业秘密、工作秘密、技术秘密和个人隐私"⟩
theorem rule_6c815ebee569_34 (e : Evidence) :
    review check_6c815ebee569_34 e = .conflict ↔ conflictFacts check_6c815ebee569_34 e :=
  conflict_iff check_6c815ebee569_34 e
example : tests check_6c815ebee569_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第九十四条（节选）　道路交通安全协助管理人员不得行使交通警察的行政处罚权。
直接禁止行为
-/
def check_cd73cbb174f5_94 : Rule := ⟨.direct, "道路交通安全协助管理人员", "", "行使交通警察的行政处罚权"⟩
theorem rule_cd73cbb174f5_94 (e : Evidence) :
    review check_cd73cbb174f5_94 e = .conflict ↔ conflictFacts check_cd73cbb174f5_94 e :=
  conflict_iff check_cd73cbb174f5_94 e
example : tests check_cd73cbb174f5_94 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三十一条（节选）　不得接入无网络预约出租汽车运输证的车辆和无网络预约出租汽车驾驶员证的驾驶员。
直接禁止行为
-/
def check_0ee86020247a_31 : Rule := ⟨.direct, "", "", "接入无网络预约出租汽车运输证的车辆和无网络预约出租汽车驾驶员证的驾驶员"⟩
theorem rule_0ee86020247a_31 (e : Evidence) :
    review check_0ee86020247a_31 e = .conflict ↔ conflictFacts check_0ee86020247a_31 e :=
  conflict_iff check_0ee86020247a_31 e
example : tests check_0ee86020247a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十五条（节选）　未经自治区邮电通信主管部门审批，不得在一、二级干线无线通道的净空控制范围内新建或修建影响和阻挡电波正常传输的建筑物和构筑物。
须事先取得批准
-/
def check_c351da1cef2c_35 : Rule := ⟨.prior .approval, "未经自治区邮电通信主管部门审批，", "未经自治区邮电通信主管部门审批", "在一、二级干线无线通道的净空控制范围内新建或修建影响和阻挡电波正常传输的建筑物和构筑物"⟩
theorem rule_c351da1cef2c_35 (e : Evidence) :
    review check_c351da1cef2c_35 e = .conflict ↔ conflictFacts check_c351da1cef2c_35 e :=
  conflict_iff check_c351da1cef2c_35 e
example : tests check_c351da1cef2c_35 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第三十六条（节选）　严禁收购无证明或个人出售的废旧邮电通信器材。
直接禁止行为
-/
def check_c351da1cef2c_36 : Rule := ⟨.direct, "", "", "收购无证明或个人出售的废旧邮电通信器材"⟩
theorem rule_c351da1cef2c_36 (e : Evidence) :
    review check_c351da1cef2c_36 e = .conflict ↔ conflictFacts check_c351da1cef2c_36 e :=
  conflict_iff check_c351da1cef2c_36 e
example : tests check_c351da1cef2c_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第十二条（节选）　雷电灾害的预报、警报、预警信号由气象主管机构所属气象台站统一向社会发布，其他组织和个人不得向社会发布雷电灾害预报、警报、预警信号。
直接禁止行为
-/
def check_67c3ed3cee5e_12 : Rule := ⟨.direct, "雷电灾害的预报、警报、预警信号由气象主管机构所属气象台站统一向社会发布，其他组织和个人", "", "向社会发布雷电灾害预报、警报、预警信号"⟩
theorem rule_67c3ed3cee5e_12 (e : Evidence) :
    review check_67c3ed3cee5e_12 e = .conflict ↔ conflictFacts check_67c3ed3cee5e_12 e :=
  conflict_iff check_67c3ed3cee5e_12 e
example : tests check_67c3ed3cee5e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《西藏自治区防雷减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752d9bce93297
原文节选
第十五条（节选）　禁止生产、销售、安装、使用不合格的防雷产品。
直接禁止行为
-/
def check_67c3ed3cee5e_15 : Rule := ⟨.direct, "", "", "生产、销售、安装、使用不合格的防雷产品"⟩
theorem rule_67c3ed3cee5e_15 (e : Evidence) :
    review check_67c3ed3cee5e_15 e = .conflict ↔ conflictFacts check_67c3ed3cee5e_15 e :=
  conflict_iff check_67c3ed3cee5e_15 e
example : tests check_67c3ed3cee5e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
