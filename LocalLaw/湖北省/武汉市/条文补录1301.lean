import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第十六条（节选）　借款人的贷款期限加借款人的实际年龄一般不得超出其法定退休年龄；
直接禁止行为
-/
def check_e181b4e11718_16 : Rule := ⟨.direct, "借款人的贷款期限加借款人的实际年龄一般", "", "超出其法定退休年龄"⟩
theorem rule_e181b4e11718_16 (e : Evidence) :
    review check_e181b4e11718_16 e = .conflict ↔ conflictFacts check_e181b4e11718_16 e :=
  conflict_iff check_e181b4e11718_16 e
example : tests check_e181b4e11718_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二十三条（节选）　受委托银行和房地产开发企业不得拒绝符合住房公积金贷款条件的职工申请住房公积金贷款。
直接禁止行为
-/
def check_e181b4e11718_23 : Rule := ⟨.direct, "受委托银行和房地产开发企业", "", "拒绝符合住房公积金贷款条件的职工申请住房公积金贷款"⟩
theorem rule_e181b4e11718_23 (e : Evidence) :
    review check_e181b4e11718_23 e = .conflict ↔ conflictFacts check_e181b4e11718_23 e :=
  conflict_iff check_e181b4e11718_23 e
example : tests check_e181b4e11718_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二十一条（节选）　专利代理、技术贸易、信息咨询、资产评估和其他从事专利服务的机构不得出具虚假专利文献检索、专利资产评估报告；
直接禁止行为
-/
def check_fdfd0380d46d_21 : Rule := ⟨.direct, "专利代理、技术贸易、信息咨询、资产评估和其他从事专利服务的机构", "", "出具虚假专利文献检索、专利资产评估报告"⟩
theorem rule_fdfd0380d46d_21 (e : Evidence) :
    review check_fdfd0380d46d_21 e = .conflict ↔ conflictFacts check_fdfd0380d46d_21 e :=
  conflict_iff check_fdfd0380d46d_21 e
example : tests check_fdfd0380d46d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第八条（节选）　学校不得以保障安全为由向学生收取任何费用。
直接禁止行为
-/
def check_7833e3d77cd0_8 : Rule := ⟨.direct, "学校", "", "以保障安全为由向学生收取任何费用"⟩
theorem rule_7833e3d77cd0_8 (e : Evidence) :
    review check_7833e3d77cd0_8 e = .conflict ↔ conflictFacts check_7833e3d77cd0_8 e :=
  conflict_iff check_7833e3d77cd0_8 e
example : tests check_7833e3d77cd0_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第十一条（节选）　国家机关、事业单位、社会团体不得违反合同约定拖欠企业的货物、工程、服务等账款。
直接禁止行为
-/
def check_eea03cf3f952_11 : Rule := ⟨.direct, "国家机关、事业单位、社会团体", "", "违反合同约定拖欠企业的货物、工程、服务等账款"⟩
theorem rule_eea03cf3f952_11 (e : Evidence) :
    review check_eea03cf3f952_11 e = .conflict ↔ conflictFacts check_eea03cf3f952_11 e :=
  conflict_iff check_eea03cf3f952_11 e
example : tests check_eea03cf3f952_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第二十六条（节选）　房地产经纪从业人员只能在一个房地产经纪机构从事业务，不得以个人名义承接房地产经纪业务。
直接禁止行为
-/
def check_6d3113ccfabc_26 : Rule := ⟨.direct, "房地产经纪从业人员只能在一个房地产经纪机构从事业务，", "", "以个人名义承接房地产经纪业务"⟩
theorem rule_6d3113ccfabc_26 (e : Evidence) :
    review check_6d3113ccfabc_26 e = .conflict ↔ conflictFacts check_6d3113ccfabc_26 e :=
  conflict_iff check_6d3113ccfabc_26 e
example : tests check_6d3113ccfabc_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第三十四条（节选）　互联网信息服务平台经营者不得代收代付租金、押金。
直接禁止行为
-/
def check_6d3113ccfabc_34 : Rule := ⟨.direct, "互联网信息服务平台经营者", "", "代收代付租金、押金"⟩
theorem rule_6d3113ccfabc_34 (e : Evidence) :
    review check_6d3113ccfabc_34 e = .conflict ↔ conflictFacts check_6d3113ccfabc_34 e :=
  conflict_iff check_6d3113ccfabc_34 e
example : tests check_6d3113ccfabc_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第十二条（节选）　禁止任何单位和个人无资质或者超越资质规定的经营范围承接供水工程的勘察、设计、施工、监理业务。
直接禁止行为
-/
def check_91bbf04d9f30_12 : Rule := ⟨.direct, "", "", "任何单位和个人无资质或者超越资质规定的经营范围承接供水工程的勘察、设计、施工、监理业务"⟩
theorem rule_91bbf04d9f30_12 (e : Evidence) :
    review check_91bbf04d9f30_12 e = .conflict ↔ conflictFacts check_91bbf04d9f30_12 e :=
  conflict_iff check_91bbf04d9f30_12 e
example : tests check_91bbf04d9f30_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三十五条（节选）　领养人不得出售、遗弃、虐待领养的犬只。
直接禁止行为
-/
def check_c6901a439bd2_35 : Rule := ⟨.direct, "领养人", "", "出售、遗弃、虐待领养的犬只"⟩
theorem rule_c6901a439bd2_35 (e : Evidence) :
    review check_c6901a439bd2_35 e = .conflict ↔ conflictFacts check_c6901a439bd2_35 e :=
  conflict_iff check_c6901a439bd2_35 e
example : tests check_c6901a439bd2_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三十六条（节选）　重点管理区内禁止设立犬只经营性养殖场所。
直接禁止行为
-/
def check_c6901a439bd2_36 : Rule := ⟨.direct, "重点管理区内", "", "设立犬只经营性养殖场所"⟩
theorem rule_c6901a439bd2_36 (e : Evidence) :
    review check_c6901a439bd2_36 e = .conflict ↔ conflictFacts check_c6901a439bd2_36 e :=
  conflict_iff check_c6901a439bd2_36 e
example : tests check_c6901a439bd2_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四十九条（节选）　康养产业开发者或者经营者不得以虚假广告欺骗、误导、诱导老年人。
直接禁止行为
-/
def check_44df46b30abd_49 : Rule := ⟨.direct, "康养产业开发者或者经营者", "", "以虚假广告欺骗、误导、诱导老年人"⟩
theorem rule_44df46b30abd_49 (e : Evidence) :
    review check_44df46b30abd_49 e = .conflict ↔ conflictFacts check_44df46b30abd_49 e :=
  conflict_iff check_44df46b30abd_49 e
example : tests check_44df46b30abd_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市地质灾害防治和地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478dcd023883
原文节选
第三十七条（节选）　专项规划不得违背和变更地质环境保护和利用规划确定的强制性内容。
直接禁止行为
-/
def check_e1a445aef35f_37 : Rule := ⟨.direct, "专项规划", "", "违背和变更地质环境保护和利用规划确定的强制性内容"⟩
theorem rule_e1a445aef35f_37 (e : Evidence) :
    review check_e1a445aef35f_37 e = .conflict ↔ conflictFacts check_e1a445aef35f_37 e :=
  conflict_iff check_e1a445aef35f_37 e
example : tests check_e1a445aef35f_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第十三条（节选）　禁止涂改、伪造、冒用、转借城市公共客运交通营运证。
直接禁止行为
-/
def check_1af9c50b099a_13 : Rule := ⟨.direct, "", "", "涂改、伪造、冒用、转借城市公共客运交通营运证"⟩
theorem rule_1af9c50b099a_13 (e : Evidence) :
    review check_1af9c50b099a_13 e = .conflict ↔ conflictFacts check_1af9c50b099a_13 e :=
  conflict_iff check_1af9c50b099a_13 e
example : tests check_1af9c50b099a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第十八条（节选）　不得设置户外广告。
直接禁止行为
-/
def check_2312fd1bb6b7_18 : Rule := ⟨.direct, "", "", "设置户外广告"⟩
theorem rule_2312fd1bb6b7_18 (e : Evidence) :
    review check_2312fd1bb6b7_18 e = .conflict ↔ conflictFacts check_2312fd1bb6b7_18 e :=
  conflict_iff check_2312fd1bb6b7_18 e
example : tests check_2312fd1bb6b7_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第二十条（节选）　公园内的亭、廊、榭、阁等园林建筑，不得改变其用途。
直接禁止行为
-/
def check_2312fd1bb6b7_20 : Rule := ⟨.direct, "公园内的亭、廊、榭、阁等园林建筑，", "", "改变其用途"⟩
theorem rule_2312fd1bb6b7_20 (e : Evidence) :
    review check_2312fd1bb6b7_20 e = .conflict ↔ conflictFacts check_2312fd1bb6b7_20 e :=
  conflict_iff check_2312fd1bb6b7_20 e
example : tests check_2312fd1bb6b7_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第十三条（节选）　有关审批部门不得违反规定批准在城市绿线范围内进行与绿化无关的建设。
直接禁止行为
-/
def check_141d63126827_13 : Rule := ⟨.direct, "有关审批部门", "", "违反规定批准在城市绿线范围内进行与绿化无关的建设"⟩
theorem rule_141d63126827_13 (e : Evidence) :
    review check_141d63126827_13 e = .conflict ↔ conflictFacts check_141d63126827_13 e :=
  conflict_iff check_141d63126827_13 e
example : tests check_141d63126827_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第十五条（节选）　非依法定条件和程序，不得调整基本生态控制线。
直接禁止行为
-/
def check_2d0221cc7fc0_15 : Rule := ⟨.direct, "非依法定条件和程序，", "", "调整基本生态控制线"⟩
theorem rule_2d0221cc7fc0_15 (e : Evidence) :
    review check_2d0221cc7fc0_15 e = .conflict ↔ conflictFacts check_2d0221cc7fc0_15 e :=
  conflict_iff check_2d0221cc7fc0_15 e
example : tests check_2d0221cc7fc0_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第十条（节选）　非宗教团体、非宗教活动场所不得接受宗教性捐献。
直接禁止行为
-/
def check_95f689ff31a6_10 : Rule := ⟨.direct, "非宗教团体、非宗教活动场所", "", "接受宗教性捐献"⟩
theorem rule_95f689ff31a6_10 (e : Evidence) :
    review check_95f689ff31a6_10 e = .conflict ↔ conflictFacts check_95f689ff31a6_10 e :=
  conflict_iff check_95f689ff31a6_10 e
example : tests check_95f689ff31a6_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第二十五条（节选）　非宗教团体、非宗教活动场所不得组织、举行宗教活动。
直接禁止行为
-/
def check_95f689ff31a6_25 : Rule := ⟨.direct, "非宗教团体、非宗教活动场所", "", "组织、举行宗教活动"⟩
theorem rule_95f689ff31a6_25 (e : Evidence) :
    review check_95f689ff31a6_25 e = .conflict ↔ conflictFacts check_95f689ff31a6_25 e :=
  conflict_iff check_95f689ff31a6_25 e
example : tests check_95f689ff31a6_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第二十九条（节选）　宗教团体、宗教活动场所依法所有或者管理、使用的财产受法律保护，任何组织和个人不得侵占、挪用、私分和损毁。
直接禁止行为
-/
def check_95f689ff31a6_29 : Rule := ⟨.direct, "宗教团体、宗教活动场所依法所有或者管理、使用的财产受法律保护，任何组织和个人", "", "侵占、挪用、私分和损毁"⟩
theorem rule_95f689ff31a6_29 (e : Evidence) :
    review check_95f689ff31a6_29 e = .conflict ↔ conflictFacts check_95f689ff31a6_29 e :=
  conflict_iff check_95f689ff31a6_29 e
example : tests check_95f689ff31a6_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第三十四条（节选）　严禁将厨余垃圾用作食品或者食品原料。
直接禁止行为
-/
def check_f13be06f7fe1_34 : Rule := ⟨.direct, "", "", "将厨余垃圾用作食品或者食品原料"⟩
theorem rule_f13be06f7fe1_34 (e : Evidence) :
    review check_f13be06f7fe1_34 e = .conflict ↔ conflictFacts check_f13be06f7fe1_34 e :=
  conflict_iff check_f13be06f7fe1_34 e
example : tests check_f13be06f7fe1_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三条（节选）　禁止歧视、侮辱、侵害残疾人。
直接禁止行为
-/
def check_088f7da97324_3 : Rule := ⟨.direct, "", "", "歧视、侮辱、侵害残疾人"⟩
theorem rule_088f7da97324_3 (e : Evidence) :
    review check_088f7da97324_3 e = .conflict ↔ conflictFacts check_088f7da97324_3 e :=
  conflict_iff check_088f7da97324_3 e
example : tests check_088f7da97324_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第二十五条（节选）　普通高级中等学校、中等职业学校和市属高等学校，不得拒绝招收符合国家规定录取标准的残疾考生入学。
直接禁止行为
-/
def check_088f7da97324_25 : Rule := ⟨.direct, "普通高级中等学校、中等职业学校和市属高等学校，", "", "拒绝招收符合国家规定录取标准的残疾考生入学"⟩
theorem rule_088f7da97324_25 (e : Evidence) :
    review check_088f7da97324_25 e = .conflict ↔ conflictFacts check_088f7da97324_25 e :=
  conflict_iff check_088f7da97324_25 e
example : tests check_088f7da97324_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十二条（节选）　禁止机动车安装、使用影响交通技术监控设备正常运行或者妨碍交通安全的照明、音响、镜面反光遮阳膜等装置和材料。
直接禁止行为
-/
def check_d0d85bf6baa2_12 : Rule := ⟨.direct, "", "", "机动车安装、使用影响交通技术监控设备正常运行或者妨碍交通安全的照明、音响、镜面反光遮阳膜等装置和材料"⟩
theorem rule_d0d85bf6baa2_12 (e : Evidence) :
    review check_d0d85bf6baa2_12 e = .conflict ↔ conflictFacts check_d0d85bf6baa2_12 e :=
  conflict_iff check_d0d85bf6baa2_12 e
example : tests check_d0d85bf6baa2_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十五条（节选）　禁止伪造、变造或者使用伪造、变造的电动自行车、残疾人机动轮椅车号牌、登记证、行驶证；
直接禁止行为
-/
def check_d0d85bf6baa2_15 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造的电动自行车、残疾人机动轮椅车号牌、登记证、行驶证"⟩
theorem rule_d0d85bf6baa2_15 (e : Evidence) :
    review check_d0d85bf6baa2_15 e = .conflict ↔ conflictFacts check_d0d85bf6baa2_15 e :=
  conflict_iff check_d0d85bf6baa2_15 e
example : tests check_d0d85bf6baa2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十七条（节选）　禁止以有偿提供或者购买道路交通安全违法行为记分分值等方式处理交通技术监控设备记录的交通安全违法行为。
直接禁止行为
-/
def check_d0d85bf6baa2_17 : Rule := ⟨.direct, "", "", "以有偿提供或者购买道路交通安全违法行为记分分值等方式处理交通技术监控设备记录的交通安全违法行为"⟩
theorem rule_d0d85bf6baa2_17 (e : Evidence) :
    review check_d0d85bf6baa2_17 e = .conflict ↔ conflictFacts check_d0d85bf6baa2_17 e :=
  conflict_iff check_d0d85bf6baa2_17 e
example : tests check_d0d85bf6baa2_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二十八条（节选）　禁止擅自改变停车场使用性质和用途。
擅自行为限制
-/
def check_d0d85bf6baa2_28 : Rule := ⟨.unilateral, "", "擅自", "改变停车场使用性质和用途"⟩
theorem rule_d0d85bf6baa2_28 (e : Evidence) :
    review check_d0d85bf6baa2_28 e = .conflict ↔ conflictFacts check_d0d85bf6baa2_28 e :=
  conflict_iff check_d0d85bf6baa2_28 e
example : tests check_d0d85bf6baa2_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第六条（节选）　禁止在报纸、杂志、书籍、音像等出版物和广播、电视、演出及其他活动中出现带有歧视、侮辱少数民族内容的语言、文字、图像和画面。
直接禁止行为
-/
def check_99f506cd5744_6 : Rule := ⟨.direct, "", "", "在报纸、杂志、书籍、音像等出版物和广播、电视、演出及其他活动中出现带有歧视、侮辱少数民族内容的语言、文字、图像和画面"⟩
theorem rule_99f506cd5744_6 (e : Evidence) :
    review check_99f506cd5744_6 e = .conflict ↔ conflictFacts check_99f506cd5744_6 e :=
  conflict_iff check_99f506cd5744_6 e
example : tests check_99f506cd5744_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第二十六条（节选）　经营非清真食品不得使用清真专用标牌。
直接禁止行为
-/
def check_99f506cd5744_26 : Rule := ⟨.direct, "经营非清真食品", "", "使用清真专用标牌"⟩
theorem rule_99f506cd5744_26 (e : Evidence) :
    review check_99f506cd5744_26 e = .conflict ↔ conflictFacts check_99f506cd5744_26 e :=
  conflict_iff check_99f506cd5744_26 e
example : tests check_99f506cd5744_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十七条（节选）　工会所属企业、事业单位的财产受法律保护，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_045fd4103b9f_37 : Rule := ⟨.direct, "工会所属企业、事业单位的财产受法律保护，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_045fd4103b9f_37 (e : Evidence) :
    review check_045fd4103b9f_37 e = .conflict ↔ conflictFacts check_045fd4103b9f_37 e :=
  conflict_iff check_045fd4103b9f_37 e
example : tests check_045fd4103b9f_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第十四条（节选）　禁止违法利用、占用府澴河流域水域岸线。
直接禁止行为
-/
def check_adeab8e113c9_14 : Rule := ⟨.direct, "", "", "违法利用、占用府澴河流域水域岸线"⟩
theorem rule_adeab8e113c9_14 (e : Evidence) :
    review check_adeab8e113c9_14 e = .conflict ↔ conflictFacts check_adeab8e113c9_14 e :=
  conflict_iff check_adeab8e113c9_14 e
example : tests check_adeab8e113c9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第三十二条（节选）　禁止生产、销售、使用没有产品标准或者达不到产品标准的墙体材料。
直接禁止行为
-/
def check_72b048b017f6_32 : Rule := ⟨.direct, "", "", "生产、销售、使用没有产品标准或者达不到产品标准的墙体材料"⟩
theorem rule_72b048b017f6_32 (e : Evidence) :
    review check_72b048b017f6_32 e = .conflict ↔ conflictFacts check_72b048b017f6_32 e :=
  conflict_iff check_72b048b017f6_32 e
example : tests check_72b048b017f6_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十五条（节选）　禁止发布烟草广告、开展烟草促销或者冠名赞助活动。
直接禁止行为
-/
def check_a55396d5dbd2_15 : Rule := ⟨.direct, "", "", "发布烟草广告、开展烟草促销或者冠名赞助活动"⟩
theorem rule_a55396d5dbd2_15 (e : Evidence) :
    review check_a55396d5dbd2_15 e = .conflict ↔ conflictFacts check_a55396d5dbd2_15 e :=
  conflict_iff check_a55396d5dbd2_15 e
example : tests check_a55396d5dbd2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第十六条（节选）　禁止使用财政性资金购买烟草制品。
直接禁止行为
-/
def check_a55396d5dbd2_16 : Rule := ⟨.direct, "", "", "使用财政性资金购买烟草制品"⟩
theorem rule_a55396d5dbd2_16 (e : Evidence) :
    review check_a55396d5dbd2_16 e = .conflict ↔ conflictFacts check_a55396d5dbd2_16 e :=
  conflict_iff check_a55396d5dbd2_16 e
example : tests check_a55396d5dbd2_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第十七条（节选）　严禁利用文化娱乐场所进行卖淫、嫖娼、赌搏等违法犯罪活动。
直接禁止行为
-/
def check_1ec5836c191b_17 : Rule := ⟨.direct, "", "", "利用文化娱乐场所进行卖淫、嫖娼、赌搏等违法犯罪活动"⟩
theorem rule_1ec5836c191b_17 (e : Evidence) :
    review check_1ec5836c191b_17 e = .conflict ↔ conflictFacts check_1ec5836c191b_17 e :=
  conflict_iff check_1ec5836c191b_17 e
example : tests check_1ec5836c191b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市文化市场管理办法》
https://flk.npc.gov.cn/detail?id=ff808181821b262901822373bbf223d3
原文节选
第二十条（节选）　禁止出租、转让文化经营许可证。
直接禁止行为
-/
def check_1ec5836c191b_20 : Rule := ⟨.direct, "", "", "出租、转让文化经营许可证"⟩
theorem rule_1ec5836c191b_20 (e : Evidence) :
    review check_1ec5836c191b_20 e = .conflict ↔ conflictFacts check_1ec5836c191b_20 e :=
  conflict_iff check_1ec5836c191b_20 e
example : tests check_1ec5836c191b_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第四条（节选）　捐赠的款物专门用于文物保护事业，不得侵占或者挪用。
直接禁止行为
-/
def check_11341d9b6433_4 : Rule := ⟨.direct, "捐赠的款物专门用于文物保护事业，", "", "侵占或者挪用"⟩
theorem rule_11341d9b6433_4 (e : Evidence) :
    review check_11341d9b6433_4 e = .conflict ↔ conflictFacts check_11341d9b6433_4 e :=
  conflict_iff check_11341d9b6433_4 e
example : tests check_11341d9b6433_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第十条（节选）　禁止在古文化遗址内倾倒腐蚀性物品、种植有损古文化遗址的植物或者进行有损古文化遗址的挖掘、取土、打桩、顶进、钻探、采石等作业。
直接禁止行为
-/
def check_11341d9b6433_10 : Rule := ⟨.direct, "", "", "在古文化遗址内倾倒腐蚀性物品、种植有损古文化遗址的植物或者进行有损古文化遗址的挖掘、取土、打桩、顶进、钻探、采石等作业"⟩
theorem rule_11341d9b6433_10 (e : Evidence) :
    review check_11341d9b6433_10 e = .conflict ↔ conflictFacts check_11341d9b6433_10 e :=
  conflict_iff check_11341d9b6433_10 e
example : tests check_11341d9b6433_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十五条（节选）　不得向旅游者索取额外费用。
直接禁止行为
-/
def check_8ae7d6606ffe_35 : Rule := ⟨.direct, "", "", "向旅游者索取额外费用"⟩
theorem rule_8ae7d6606ffe_35 (e : Evidence) :
    review check_8ae7d6606ffe_35 e = .conflict ↔ conflictFacts check_8ae7d6606ffe_35 e :=
  conflict_iff check_8ae7d6606ffe_35 e
example : tests check_8ae7d6606ffe_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十六条（节选）　不得直接或者变相向旅游者索取小费。
直接禁止行为
-/
def check_8ae7d6606ffe_36 : Rule := ⟨.direct, "", "", "直接或者变相向旅游者索取小费"⟩
theorem rule_8ae7d6606ffe_36 (e : Evidence) :
    review check_8ae7d6606ffe_36 e = .conflict ↔ conflictFacts check_8ae7d6606ffe_36 e :=
  conflict_iff check_8ae7d6606ffe_36 e
example : tests check_8ae7d6606ffe_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四十九条（节选）　禁止向未成年人出售或者提供烟酒。
直接禁止行为
-/
def check_486b456528a5_49 : Rule := ⟨.direct, "", "", "向未成年人出售或者提供烟酒"⟩
theorem rule_486b456528a5_49 (e : Evidence) :
    review check_486b456528a5_49 e = .conflict ↔ conflictFacts check_486b456528a5_49 e :=
  conflict_iff check_486b456528a5_49 e
example : tests check_486b456528a5_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十一条（节选）　禁止毁林开垦、采石、采砂、采土、采种和违反操作技术规程采脂、挖笋、掘根、剥树皮及过度修枝等毁林行为。
直接禁止行为
-/
def check_5119c85ef7da_11 : Rule := ⟨.direct, "", "", "毁林开垦、采石、采砂、采土、采种和违反操作技术规程采脂、挖笋、掘根、剥树皮及过度修枝等毁林行为"⟩
theorem rule_5119c85ef7da_11 (e : Evidence) :
    review check_5119c85ef7da_11 e = .conflict ↔ conflictFacts check_5119c85ef7da_11 e :=
  conflict_iff check_5119c85ef7da_11 e
example : tests check_5119c85ef7da_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十五条（节选）　其他单位和个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_319b0441d5e1_25 : Rule := ⟨.direct, "其他单位和个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_319b0441d5e1_25 (e : Evidence) :
    review check_319b0441d5e1_25 e = .conflict ↔ conflictFacts check_319b0441d5e1_25 e :=
  conflict_iff check_319b0441d5e1_25 e
example : tests check_319b0441d5e1_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第二十四条（节选）　再生水可用于绿化、景观、道路清洗等，不得用于饮用、养殖、灌溉食用作物。
直接禁止行为
-/
def check_41e768e84e07_24 : Rule := ⟨.direct, "再生水可用于绿化、景观、道路清洗等，", "", "用于饮用、养殖、灌溉食用作物"⟩
theorem rule_41e768e84e07_24 (e : Evidence) :
    review check_41e768e84e07_24 e = .conflict ↔ conflictFacts check_41e768e84e07_24 e :=
  conflict_iff check_41e768e84e07_24 e
example : tests check_41e768e84e07_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第二十七条（节选）　禁止在江河、湖泊、水库和人工水道水域范围内新建对水体有污染的餐饮等经营场所。
直接禁止行为
-/
def check_41e768e84e07_27 : Rule := ⟨.direct, "", "", "在江河、湖泊、水库和人工水道水域范围内新建对水体有污染的餐饮等经营场所"⟩
theorem rule_41e768e84e07_27 (e : Evidence) :
    review check_41e768e84e07_27 e = .conflict ↔ conflictFacts check_41e768e84e07_27 e :=
  conflict_iff check_41e768e84e07_27 e
example : tests check_41e768e84e07_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十二条（节选）　城乡建设不得填堵具有调蓄、灌溉功能的塘堰、洼地、沟汊；
直接禁止行为
-/
def check_41e768e84e07_42 : Rule := ⟨.direct, "城乡建设", "", "填堵具有调蓄、灌溉功能的塘堰、洼地、沟汊"⟩
theorem rule_41e768e84e07_42 (e : Evidence) :
    review check_41e768e84e07_42 e = .conflict ↔ conflictFacts check_41e768e84e07_42 e :=
  conflict_iff check_41e768e84e07_42 e
example : tests check_41e768e84e07_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第四十三条（节选）　禁止在江河、湖泊、水库、渠道最高水位线以下的滩地和岸坡堆放、存贮固体废弃物、其他污染物以及破坏植被。
直接禁止行为
-/
def check_41e768e84e07_43 : Rule := ⟨.direct, "", "", "在江河、湖泊、水库、渠道最高水位线以下的滩地和岸坡堆放、存贮固体废弃物、其他污染物以及破坏植被"⟩
theorem rule_41e768e84e07_43 (e : Evidence) :
    review check_41e768e84e07_43 e = .conflict ↔ conflictFacts check_41e768e84e07_43 e :=
  conflict_iff check_41e768e84e07_43 e
example : tests check_41e768e84e07_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十九条（节选）　有关单位或者个人不得干扰、阻碍设置永久性测量标志。
直接禁止行为
-/
def check_b34aa2023799_39 : Rule := ⟨.direct, "有关单位或者个人", "", "干扰、阻碍设置永久性测量标志"⟩
theorem rule_b34aa2023799_39 (e : Evidence) :
    review check_b34aa2023799_39 e = .conflict ↔ conflictFacts check_b34aa2023799_39 e :=
  conflict_iff check_b34aa2023799_39 e
example : tests check_b34aa2023799_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第四十三条（节选）　编制、出版、展示地图，不得侵犯他人著作权。
直接禁止行为
-/
def check_b34aa2023799_43 : Rule := ⟨.direct, "编制、出版、展示地图，", "", "侵犯他人著作权"⟩
theorem rule_b34aa2023799_43 (e : Evidence) :
    review check_b34aa2023799_43 e = .conflict ↔ conflictFacts check_b34aa2023799_43 e :=
  conflict_iff check_b34aa2023799_43 e
example : tests check_b34aa2023799_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十一条（节选）　严禁任何单位和个人填湖。
直接禁止行为
-/
def check_5f86a9b1f830_11 : Rule := ⟨.direct, "", "", "任何单位和个人填湖"⟩
theorem rule_5f86a9b1f830_11 (e : Evidence) :
    review check_5f86a9b1f830_11 e = .conflict ↔ conflictFacts check_5f86a9b1f830_11 e :=
  conflict_iff check_5f86a9b1f830_11 e
example : tests check_5f86a9b1f830_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十六条（节选）　湖泊规划控制范围内城镇排水设施未覆盖的区域不得进行开发建设。
直接禁止行为
-/
def check_5f86a9b1f830_16 : Rule := ⟨.direct, "湖泊规划控制范围内城镇排水设施未覆盖的区域", "", "进行开发建设"⟩
theorem rule_5f86a9b1f830_16 (e : Evidence) :
    review check_5f86a9b1f830_16 e = .conflict ↔ conflictFacts check_5f86a9b1f830_16 e :=
  conflict_iff check_5f86a9b1f830_16 e
example : tests check_5f86a9b1f830_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十九条（节选）　禁止向湖泊倾倒垃圾、渣土及有毒、有害物质。
直接禁止行为
-/
def check_5f86a9b1f830_19 : Rule := ⟨.direct, "", "", "向湖泊倾倒垃圾、渣土及有毒、有害物质"⟩
theorem rule_5f86a9b1f830_19 (e : Evidence) :
    review check_5f86a9b1f830_19 e = .conflict ↔ conflictFacts check_5f86a9b1f830_19 e :=
  conflict_iff check_5f86a9b1f830_19 e
example : tests check_5f86a9b1f830_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第二十四条（节选）　湖泊规划控制范围内已有的不符合湖泊保护规划的建筑物、构筑物和设施，不得改建和扩建；
直接禁止行为
-/
def check_5f86a9b1f830_24 : Rule := ⟨.direct, "湖泊规划控制范围内已有的不符合湖泊保护规划的建筑物、构筑物和设施，", "", "改建和扩建"⟩
theorem rule_5f86a9b1f830_24 (e : Evidence) :
    review check_5f86a9b1f830_24 e = .conflict ↔ conflictFacts check_5f86a9b1f830_24 e :=
  conflict_iff check_5f86a9b1f830_24 e
example : tests check_5f86a9b1f830_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第四十五条（节选）　不得泄露业主信息；
直接禁止行为
-/
def check_e20e554c4e88_45 : Rule := ⟨.direct, "", "", "泄露业主信息"⟩
theorem rule_e20e554c4e88_45 (e : Evidence) :
    review check_e20e554c4e88_45 e = .conflict ↔ conflictFacts check_e20e554c4e88_45 e :=
  conflict_iff check_e20e554c4e88_45 e
example : tests check_e20e554c4e88_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第二条（节选）　在本市行政区域内禁止生产、销售和使用含磷洗涤用品。
直接禁止行为
-/
def check_4ed78de65167_2 : Rule := ⟨.direct, "在本市行政区域内", "", "生产、销售和使用含磷洗涤用品"⟩
theorem rule_4ed78de65167_2 (e : Evidence) :
    review check_4ed78de65167_2 e = .conflict ↔ conflictFacts check_4ed78de65167_2 e :=
  conflict_iff check_4ed78de65167_2 e
example : tests check_4ed78de65167_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第十条（节选）　在本市行政区域内禁止发布宣传含磷洗涤用品的广告。
直接禁止行为
-/
def check_4ed78de65167_10 : Rule := ⟨.direct, "在本市行政区域内", "", "发布宣传含磷洗涤用品的广告"⟩
theorem rule_4ed78de65167_10 (e : Evidence) :
    review check_4ed78de65167_10 e = .conflict ↔ conflictFacts check_4ed78de65167_10 e :=
  conflict_iff check_4ed78de65167_10 e
example : tests check_4ed78de65167_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市街道办事处条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016402f578e57272
原文节选
第六条（节选）　市、区人民政府有关部门不得擅自将职责范围内的行政事务委托或者交由街道办事处承担；
擅自行为限制
-/
def check_c6903295ebfb_6 : Rule := ⟨.unilateral, "市、区人民政府有关部门", "擅自", "将职责范围内的行政事务委托或者交由街道办事处承担"⟩
theorem rule_c6903295ebfb_6 (e : Evidence) :
    review check_c6903295ebfb_6 e = .conflict ↔ conflictFacts check_c6903295ebfb_6 e :=
  conflict_iff check_c6903295ebfb_6 e
example : tests check_c6903295ebfb_6 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十九条（节选）　医疗机构要及时抢救，不得拒绝、推诿。
直接禁止行为
-/
def check_1de8a7f27c28_19 : Rule := ⟨.direct, "医疗机构要及时抢救，", "", "拒绝、推诿"⟩
theorem rule_1de8a7f27c28_19 (e : Evidence) :
    review check_1de8a7f27c28_19 e = .conflict ↔ conflictFacts check_1de8a7f27c28_19 e :=
  conflict_iff check_1de8a7f27c28_19 e
example : tests check_1de8a7f27c28_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市防洪管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb60fab1935a2
原文节选
第十八条（节选）　专防单位从事生产、经营等活动不得影响河势稳定、堤防安全。
直接禁止行为
-/
def check_2c2158b685c1_18 : Rule := ⟨.direct, "专防单位从事生产、经营等活动", "", "影响河势稳定、堤防安全"⟩
theorem rule_2c2158b685c1_18 (e : Evidence) :
    review check_2c2158b685c1_18 e = .conflict ↔ conflictFacts check_2c2158b685c1_18 e :=
  conflict_iff check_2c2158b685c1_18 e
example : tests check_2c2158b685c1_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十二条（节选）　单位和个人不得冒用非物质文化遗产代表性项目的代表性传承人、保护单位的名义开展传承、传播活动。
直接禁止行为
-/
def check_4d444733aee1_12 : Rule := ⟨.direct, "单位和个人", "", "冒用非物质文化遗产代表性项目的代表性传承人、保护单位的名义开展传承、传播活动"⟩
theorem rule_4d444733aee1_12 (e : Evidence) :
    review check_4d444733aee1_12 e = .conflict ↔ conflictFacts check_4d444733aee1_12 e :=
  conflict_iff check_4d444733aee1_12 e
example : tests check_4d444733aee1_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三十二条（节选）　任何单位不得强制台湾同胞投资企业参加各类评比、赞助、产品展览等活动。
直接禁止行为
-/
def check_22888001b60e_32 : Rule := ⟨.direct, "任何单位", "", "强制台湾同胞投资企业参加各类评比、赞助、产品展览等活动"⟩
theorem rule_22888001b60e_32 (e : Evidence) :
    review check_22888001b60e_32 e = .conflict ↔ conflictFacts check_22888001b60e_32 e :=
  conflict_iff check_22888001b60e_32 e
example : tests check_22888001b60e_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
