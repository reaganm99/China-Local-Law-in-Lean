import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十七条（节选）　科技成果持有人可以采用下列方式进行科技成果转化：（一）自行投资实施转化；（二）向他人转让科技成果；（三）许可他人使用科技成果；（四）以科技成果作为合作条件，与他人共同实施转化；（五）以科技成果作价投资，折算股份或者出资比例；（六）其他协商确定的方式。
逐项权限核对
-/
def check_736701d5a470_17 : Rule := ⟨.option, "科技成果持有人可以采用下列方式进行科技成果转化：", ["自行投资实施转化", "向他人转让科技成果", "许可他人使用科技成果", "以科技成果作为合作条件，与他人共同实施转化", "以科技成果作价投资，折算股份或者出资比例", "其他协商确定的方式"]⟩
theorem rule_736701d5a470_17 (e : Evidence) (k : Nat) (s : String) (h : check_736701d5a470_17.items[k]? = some s) :
    (review check_736701d5a470_17 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_736701d5a470_17 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_736701d5a470_17 e k s h, applicable check_736701d5a470_17 e k s h⟩
example : probes check_736701d5a470_17 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第十五条（节选）　非物质文化遗产代表性传承人、生产单位、保护单位在有效保护的基础上，可以采取下列方式合理开发利用：（一）开展传统技艺产品设计研发工作，促进非物质文化遗产技术研究和成果转化应用推广；（二）建立非物质文化遗产工坊、传习所等场所，为非物质文化遗产传播提供平台；（三）通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，开发具有咸阳特色的传统文化产品和服务；（四）加强非物质文化遗产代表性项目对外合作与交流，开展以弘扬优秀非物质文化遗产为主题的文化艺术创作。
逐项权限核对
-/
def check_f014826b5d4c_15 : Rule := ⟨.option, "非物质文化遗产代表性传承人、生产单位、保护单位在有效保护的基础上，可以采取下列方式合理开发利用：", ["开展传统技艺产品设计研发工作，促进非物质文化遗产技术研究和成果转化应用推广", "建立非物质文化遗产工坊、传习所等场所，为非物质文化遗产传播提供平台", "通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，开发具有咸阳特色的传统文化产品和服务", "加强非物质文化遗产代表性项目对外合作与交流，开展以弘扬优秀非物质文化遗产为主题的文化艺术创作"]⟩
theorem rule_f014826b5d4c_15 (e : Evidence) (k : Nat) (s : String) (h : check_f014826b5d4c_15.items[k]? = some s) :
    (review check_f014826b5d4c_15 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_f014826b5d4c_15 e (k+1) = resolve .option (e.acted s)) :=
  ⟨exception_iff check_f014826b5d4c_15 e k s h, applicable check_f014826b5d4c_15 e k s h⟩
example : probes check_f014826b5d4c_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside,
     .pending, .availableOption, .invalidIndex] := by rfl

end LocalLaw.Supplement
