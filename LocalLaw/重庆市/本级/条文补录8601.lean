import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第三十条（节选）　领取《独生子女父母光荣证》后，收养或者生育子女的，应当注销并收回其《独生子女父母光荣证》。依法收养残疾儿童者除外。
义务事项明示除外核对
-/
def check_300e74380f35_30 : Rule :=
  ⟨"领取《独生子女父母光荣证》后，收养或者生育子女的，", .duty, "注销并收回其《独生子女父母光荣证》", "依法收养残疾儿童者"⟩
theorem rule_300e74380f35_30 (e : Evidence) :
    (review check_300e74380f35_30 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_300e74380f35_30.exception = .yes) ∧
    (review check_300e74380f35_30 e = ordinary check_300e74380f35_30.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_300e74380f35_30.exception = .no ∧ e.happened check_300e74380f35_30.action = .yes) :=
  ⟨exception_iff check_300e74380f35_30 e, main_iff check_300e74380f35_30 e⟩
example : tests check_300e74380f35_30 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280115c24284
原文节选
第二十一条（节选）　当事人没有申请的，也可以主动调解，但当事人表示异议的除外。
可选事项明示除外核对
-/
def check_d7c2c61d3d90_21 : Rule :=
  ⟨"当事人没有申请的，也", .option, "主动调解", "当事人表示异议的"⟩
theorem rule_d7c2c61d3d90_21 (e : Evidence) :
    (review check_d7c2c61d3d90_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d7c2c61d3d90_21.exception = .yes) ∧
    (review check_d7c2c61d3d90_21 e = ordinary check_d7c2c61d3d90_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d7c2c61d3d90_21.exception = .no ∧ e.happened check_d7c2c61d3d90_21.action = .yes) :=
  ⟨exception_iff check_d7c2c61d3d90_21 e, main_iff check_d7c2c61d3d90_21 e⟩
example : tests check_d7c2c61d3d90_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十九条（节选）　听证应当公开举行，但涉及国家秘密、商业秘密或者个人隐私的除外。
义务事项明示除外核对
-/
def check_1c2cf33144fc_49 : Rule :=
  ⟨"听证", .duty, "公开举行", "涉及国家秘密、商业秘密或者个人隐私的"⟩
theorem rule_1c2cf33144fc_49 (e : Evidence) :
    (review check_1c2cf33144fc_49 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1c2cf33144fc_49.exception = .yes) ∧
    (review check_1c2cf33144fc_49 e = ordinary check_1c2cf33144fc_49.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1c2cf33144fc_49.exception = .no ∧ e.happened check_1c2cf33144fc_49.action = .yes) :=
  ⟨exception_iff check_1c2cf33144fc_49 e, main_iff check_1c2cf33144fc_49 e⟩
example : tests check_1c2cf33144fc_49 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第七十九条（节选）　利害关系人申请更正登记的，还应当提供权利人同意更正的证明材料，但是，人民法院、仲裁委员会、行政机关生效法律文书确定记载错误的除外。
义务事项明示除外核对
-/
def check_093e81c0475a_79 : Rule :=
  ⟨"利害关系人申请更正登记的，还", .duty, "提供权利人同意更正的证明材料", "人民法院、仲裁委员会、行政机关生效法律文书确定记载错误的"⟩
theorem rule_093e81c0475a_79 (e : Evidence) :
    (review check_093e81c0475a_79 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_093e81c0475a_79.exception = .yes) ∧
    (review check_093e81c0475a_79 e = ordinary check_093e81c0475a_79.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_093e81c0475a_79.exception = .no ∧ e.happened check_093e81c0475a_79.action = .yes) :=
  ⟨exception_iff check_093e81c0475a_79 e, main_iff check_093e81c0475a_79 e⟩
example : tests check_093e81c0475a_79 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第四十五条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_01c5111672d9_45 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_01c5111672d9_45 (e : Evidence) :
    (review check_01c5111672d9_45 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_01c5111672d9_45.exception = .yes) ∧
    (review check_01c5111672d9_45 e = ordinary check_01c5111672d9_45.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_01c5111672d9_45.exception = .no ∧ e.happened check_01c5111672d9_45.action = .yes) :=
  ⟨exception_iff check_01c5111672d9_45 e, main_iff check_01c5111672d9_45 e⟩
example : tests check_01c5111672d9_45 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第二十七条（节选）　设计单位不得指定生产厂家或供应商，但建筑材料、专用设备、工艺生产线等有特殊要求的除外。
禁止事项明示除外核对
-/
def check_5bd4a108cdc1_27 : Rule :=
  ⟨"设计单位", .ban, "指定生产厂家或供应商", "建筑材料、专用设备、工艺生产线等有特殊要求的"⟩
theorem rule_5bd4a108cdc1_27 (e : Evidence) :
    (review check_5bd4a108cdc1_27 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_5bd4a108cdc1_27.exception = .yes) ∧
    (review check_5bd4a108cdc1_27 e = ordinary check_5bd4a108cdc1_27.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_5bd4a108cdc1_27.exception = .no ∧ e.happened check_5bd4a108cdc1_27.action = .yes) :=
  ⟨exception_iff check_5bd4a108cdc1_27 e, main_iff check_5bd4a108cdc1_27 e⟩
example : tests check_5bd4a108cdc1_27 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第十二条（节选）　禁止利用建筑施工工地围墙（档）设置商业广告。但是，业主单位、施工单位表明名称、字号、标志、工程信息和企业形象展示的除外。
禁止事项明示除外核对
-/
def check_48c03fe9e630_12 : Rule :=
  ⟨"", .ban, "利用建筑施工工地围墙（档）设置商业广告", "业主单位、施工单位表明名称、字号、标志、工程信息和企业形象展示的"⟩
theorem rule_48c03fe9e630_12 (e : Evidence) :
    (review check_48c03fe9e630_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_48c03fe9e630_12.exception = .yes) ∧
    (review check_48c03fe9e630_12 e = ordinary check_48c03fe9e630_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_48c03fe9e630_12.exception = .no ∧ e.happened check_48c03fe9e630_12.action = .yes) :=
  ⟨exception_iff check_48c03fe9e630_12 e, main_iff check_48c03fe9e630_12 e⟩
example : tests check_48c03fe9e630_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第三十一条（节选）　对投标文件理解有争议的，应当作出不利于投标人的解释。但是，违背国家利益、社会公共利益的除外。
义务事项明示除外核对
-/
def check_52e643524797_31 : Rule :=
  ⟨"对投标文件理解有争议的，", .duty, "作出不利于投标人的解释", "违背国家利益、社会公共利益的"⟩
theorem rule_52e643524797_31 (e : Evidence) :
    (review check_52e643524797_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_52e643524797_31.exception = .yes) ∧
    (review check_52e643524797_31 e = ordinary check_52e643524797_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_52e643524797_31.exception = .no ∧ e.happened check_52e643524797_31.action = .yes) :=
  ⟨exception_iff check_52e643524797_31 e, main_iff check_52e643524797_31 e⟩
example : tests check_52e643524797_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第十三条（节选）　除《中华人民共和国法律援助法》规定的情形外，其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院应当通知法律援助机构指派律师担任辩护人。
义务事项明示除外核对
-/
def check_f6e3715d753a_13 : Rule :=
  ⟨"其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院", .duty, "通知法律援助机构指派律师担任辩护人", "《中华人民共和国法律援助法》规定的情形"⟩
theorem rule_f6e3715d753a_13 (e : Evidence) :
    (review check_f6e3715d753a_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f6e3715d753a_13.exception = .yes) ∧
    (review check_f6e3715d753a_13 e = ordinary check_f6e3715d753a_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f6e3715d753a_13.exception = .no ∧ e.happened check_f6e3715d753a_13.action = .yes) :=
  ⟨exception_iff check_f6e3715d753a_13 e, main_iff check_f6e3715d753a_13 e⟩
example : tests check_f6e3715d753a_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三十二条（节选）　人民法院对当事人起诉的民事纠纷，适宜调解的，可以先行调解，但当事人拒绝调解的除外。
可选事项明示除外核对
-/
def check_1200e13e8daf_32 : Rule :=
  ⟨"人民法院对当事人起诉的民事纠纷，适宜调解的，", .option, "先行调解", "当事人拒绝调解的"⟩
theorem rule_1200e13e8daf_32 (e : Evidence) :
    (review check_1200e13e8daf_32 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_1200e13e8daf_32.exception = .yes) ∧
    (review check_1200e13e8daf_32 e = ordinary check_1200e13e8daf_32.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_1200e13e8daf_32.exception = .no ∧ e.happened check_1200e13e8daf_32.action = .yes) :=
  ⟨exception_iff check_1200e13e8daf_32 e, main_iff check_1200e13e8daf_32 e⟩
example : tests check_1200e13e8daf_32 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第十条（节选）　市规划自然资源主管部门可以委托区县（自治县）规划自然资源主管部门签订探矿权出让合同、颁发勘查许可证，但是，由国务院自然资源主管部门授权市规划自然资源主管部门审批的除外。
可选事项明示除外核对
-/
def check_6a8481b08d26_10 : Rule :=
  ⟨"市规划自然资源主管部门", .option, "委托区县（自治县）规划自然资源主管部门签订探矿权出让合同、颁发勘查许可证", "由国务院自然资源主管部门授权市规划自然资源主管部门审批的"⟩
theorem rule_6a8481b08d26_10 (e : Evidence) :
    (review check_6a8481b08d26_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6a8481b08d26_10.exception = .yes) ∧
    (review check_6a8481b08d26_10 e = ordinary check_6a8481b08d26_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6a8481b08d26_10.exception = .no ∧ e.happened check_6a8481b08d26_10.action = .yes) :=
  ⟨exception_iff check_6a8481b08d26_10 e, main_iff check_6a8481b08d26_10 e⟩
example : tests check_6a8481b08d26_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第二十二条（节选）　市规划自然资源主管部门可以委托区县（自治县）规划自然资源主管部门签订采矿权出让合同、颁发采矿许可证，但是，由国务院自然资源主管部门授权市规划自然资源主管部门审批的除外。
可选事项明示除外核对
-/
def check_6a8481b08d26_22 : Rule :=
  ⟨"市规划自然资源主管部门", .option, "委托区县（自治县）规划自然资源主管部门签订采矿权出让合同、颁发采矿许可证", "由国务院自然资源主管部门授权市规划自然资源主管部门审批的"⟩
theorem rule_6a8481b08d26_22 (e : Evidence) :
    (review check_6a8481b08d26_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6a8481b08d26_22.exception = .yes) ∧
    (review check_6a8481b08d26_22 e = ordinary check_6a8481b08d26_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6a8481b08d26_22.exception = .no ∧ e.happened check_6a8481b08d26_22.action = .yes) :=
  ⟨exception_iff check_6a8481b08d26_22 e, main_iff check_6a8481b08d26_22 e⟩
example : tests check_6a8481b08d26_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第九条（节选）　除法律、行政法规或者国务院其他规范性文件的规定外，任何单位和个人不得强制企业购买有价证券或者以其他形式向企业集资。
禁止事项明示除外核对
-/
def check_e2af3ded93f5_9 : Rule :=
  ⟨"任何单位和个人", .ban, "强制企业购买有价证券或者以其他形式向企业集资", "法律、行政法规或者国务院其他规范性文件的规定"⟩
theorem rule_e2af3ded93f5_9 (e : Evidence) :
    (review check_e2af3ded93f5_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_e2af3ded93f5_9.exception = .yes) ∧
    (review check_e2af3ded93f5_9 e = ordinary check_e2af3ded93f5_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_e2af3ded93f5_9.exception = .no ∧ e.happened check_e2af3ded93f5_9.action = .yes) :=
  ⟨exception_iff check_e2af3ded93f5_9 e, main_iff check_e2af3ded93f5_9 e⟩
example : tests check_e2af3ded93f5_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十一条（节选）　除正常损耗和国家另有规定外，应当及时退还所抽取的样品。
义务事项明示除外核对
-/
def check_450c84cac489_31 : Rule :=
  ⟨"", .duty, "及时退还所抽取的样品", "正常损耗和国家另有规定"⟩
theorem rule_450c84cac489_31 (e : Evidence) :
    (review check_450c84cac489_31 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_450c84cac489_31.exception = .yes) ∧
    (review check_450c84cac489_31 e = ordinary check_450c84cac489_31.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_450c84cac489_31.exception = .no ∧ e.happened check_450c84cac489_31.action = .yes) :=
  ⟨exception_iff check_450c84cac489_31 e, main_iff check_450c84cac489_31 e⟩
example : tests check_450c84cac489_31 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
